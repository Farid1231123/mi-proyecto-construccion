package com.recruitpro.postulantepersona;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class postulantecontrollerpersona {

    @GetMapping("/postulacionpersona")
    public String postulaciones() {
        return "postulacionpersona";
    }
}
