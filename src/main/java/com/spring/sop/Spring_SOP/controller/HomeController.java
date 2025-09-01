package com.spring.sop.Spring_SOP.controller;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.boot.SpringApplication;



    

@Controller

public class HomeController {
	
	

	@RequestMapping(value = "/")
	public ModelAndView test(HttpServletResponse response) throws IOException {
		return new ModelAndView("home");
	}

	@RequestMapping("app1")
	public String displyapp1() {
		return "app1";

	}

	@RequestMapping("home")
	public String displyhome() {
		return "home";

	}
	
	@RequestMapping("app2")
	public String displayapp2() {
		return  "app2";
	}
	@RequestMapping("file_upload")
	public String displayfile_upload() {
		return  "file_upload";
	}
	@RequestMapping(value = "fileUpload", method = RequestMethod.POST)
	public String fileUpload(@RequestParam("img")CommonsMultipartFile file,HttpServletRequest req, Model m)
	{
		System.out.println(file.getName());
		System.out.println(file.getOriginalFilename());
		System.out.println(file.getContentType());
		System.out.println(file.getSize());
		byte[] bytes=file.getBytes();
		String path = req.getRealPath("/")+"resources"+File.separator+"img"+File.separator + file.getOriginalFilename();
		System.out.println(path);
		
		
		try {
			FileOutputStream fos=new FileOutputStream(path);
			fos.write(bytes);
			fos.close();
			System.out.println("file uploaded");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
		m.addAttribute("imgname", file.getOriginalFilename());
		
		return "file_upload";
		
		
	}
	

	   
	
    

}

	

