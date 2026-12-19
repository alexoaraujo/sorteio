//! Extract embedded Picture properties from VB6 formdata, without running the PE.
use std::{env, fs, error::Error};
use visualbasic::{VbProject, vb::{formdata::FormDataParser, guitable::GuiTableIter, property::PropertyValue}};

fn safe(s: impl AsRef<str>) -> String {
    s.as_ref().chars().map(|c| if c.is_ascii_alphanumeric() || c=='-' || c=='_' {c} else {'_'}).collect()
}
fn main() -> Result<(), Box<dyn Error>> {
    let a: Vec<String> = env::args().collect();
    if a.len()!=3 { return Err("usage: extract-pictures <exe> <out-dir>".into()); }
    let bytes=fs::read(&a[1])?;
    let project=VbProject::from_bytes(&bytes)?;
    let map=project.address_map();
    let hdr=project.vb_header();
    let gui_va=hdr.gui_table_va()?;
    let count=hdr.form_count()?;
    let entries: Vec<_>=GuiTableIter::new(map,gui_va,count).collect();
    let out=std::path::Path::new(&a[2]);
    fs::create_dir_all(out)?;
    let mut manifest=String::from("form\tformdata_va\tcontrol_index\tcontrol\tproperty\tproperty_offset_in_formdata\tblob_size\tfile\tdecoded_file\n");
    let mut n=0usize;
    for ge in entries {
        let va=ge.form_data_va()?;
        let size=ge.form_data_size()? as usize;
        if va==0 || size==0 { continue; }
        let raw=map.slice_from_va(va,size)?;
        let fd=FormDataParser::parse(raw)?;
        let form=safe(fd.form_name());
        // The designer object's own properties (not just child controls)
        // may also carry an embedded Icon/Picture payload.
        for prop in fd.form_properties_decoded() {
            if let PropertyValue::Picture(pic)=&prop.value {
                if let Some(payload)=pic.bytes() {
                    let file=format!("{form}__FORM__{}__{:02}.bin",safe(prop.name),n);
                    fs::write(out.join(&file),payload)?;
                    let decoded = if payload.len() > 14 && &payload[8..14] == b"GIF89a" {
                        let name=file.replace(".bin",".gif");
                        fs::write(out.join(&name),&payload[8..])?;
                        name
                    } else if payload.len() > 14 && payload[8..14] == [0,0,1,0,2,0] {
                        let name=file.replace(".bin",".ico");
                        fs::write(out.join(&name),&payload[8..])?;
                        name
                    } else { String::new() };
                    let abs=0x61usize + prop.offset;
                    manifest.push_str(&format!("{}\\t0x{:08X}\\t0\\tFORM\\t{}\\t0x{:X}\\t{}\\t{}\\t{}\\n",
                        form,va,prop.name,abs,payload.len(),file,decoded));
                    n+=1;
                }
            }
        }
        for fc in fd.controls() {
            let control=safe(fc.name());
            for prop in fc.properties() {
                if let PropertyValue::Picture(pic)=&prop.value {
                    if let Some(payload)=pic.bytes() {
                        let file=format!("{form}__{}__{}__{:02}.bin",control,safe(prop.name),n);
                        fs::write(out.join(&file),payload)?;
                        let decoded = if payload.len() > 14 && &payload[8..14] == b"GIF89a" {
                            let name=file.replace(".bin",".gif");
                            fs::write(out.join(&name),&payload[8..])?;
                            name
                        } else if payload.len() > 14 && payload[8..14] == [0,0,1,0,2,0] {
                            let name=file.replace(".bin",".ico");
                            fs::write(out.join(&name),&payload[8..])?;
                            name
                        } else { String::new() };
                        let abs=fc.properties_offset_in_blob() as usize + prop.offset;
                        manifest.push_str(&format!("{}\t0x{:08X}\t{}\t{}\t{}\t0x{:X}\t{}\t{}\t{}\n",
                            form,va,fc.cid(),control,prop.name,abs,payload.len(),file,decoded));
                        n+=1;
                    }
                }
            }
        }
    }
    fs::write(out.join("picture-payloads.tsv"),manifest)?;
    println!("embedded_picture_payloads={n}");
    Ok(())
}
