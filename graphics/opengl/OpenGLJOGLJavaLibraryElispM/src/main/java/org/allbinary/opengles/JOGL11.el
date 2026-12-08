;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.opengles

;JOGLEToKhronosGL11
(defclass JOGL11 (JOGL10)
  ((f_gl11 :initform nil)))

(JR.registerInterfaces (quote JOGL11) (quote (GL11 )))

    
(defun JOGL11.jnew_1 (l_gl)
  (let ((this (make-instance 'JOGL11)))
    (JOGL11.jinit_1 this l_gl)
    this))

(defun JOGL11.jinit_1 (this l_gl)
  (let ()
    (cl-block jreturn
        (JOGL11.jinit_2 this l_gl l_gl)))
  this)

    
(defun JOGL11.jnew_2 (l_gl l_gl2)
  (let ((this (make-instance 'JOGL11)))
    (JOGL11.jinit_2 this l_gl l_gl2)
    this))

(defun JOGL11.jinit_2 (this l_gl l_gl2)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JOGL10" 2 this l_gl l_gl2)
     nil)
        (setf (JR.lexicalField this 'f_gl11) (jm_getJOGLGL_0 this))))
  this)

    
(unless (fboundp 'jm_glBindBuffer_2) (cl-defgeneric jm_glBindBuffer_2 (this p1 p2)))
(cl-defmethod jm_glBindBuffer_2 ((this JOGL11) l_target l_buffer)
  (let ()
    (cl-block jreturn
        (jm_glBindBuffer_2 (JR.lexicalField this 'f_gl11) l_target l_buffer))))

    
(unless (fboundp 'jm_glBufferData_4) (cl-defgeneric jm_glBufferData_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glBufferData_4 ((this JOGL11) l_target l_size l_data l_usage)
  (let ()
    (cl-block jreturn
        (jm_glBufferData_4 (JR.lexicalField this 'f_gl11) l_target l_size l_data l_usage))))

    
(unless (fboundp 'jm_glBufferSubData_4) (cl-defgeneric jm_glBufferSubData_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glBufferSubData_4 ((this JOGL11) l_target l_offset l_size l_data)
  (let ()
    (cl-block jreturn
        (jm_glBufferSubData_4 (JR.lexicalField this 'f_gl11) l_target l_offset l_size l_data))))

    
(unless (fboundp 'jm_glClipPlanef_3) (cl-defgeneric jm_glClipPlanef_3 (this p1 p2 p3)))
(cl-defmethod jm_glClipPlanef_3 ((this JOGL11) l_plane l_equation l_offset)
  (let ()
    (cl-block jreturn
        (jm_glClipPlanef_3 (JR.lexicalField this 'f_gl11) l_plane l_equation l_offset))))

    
(unless (fboundp 'jm_glClipPlanef_2) (cl-defgeneric jm_glClipPlanef_2 (this p1 p2)))
(cl-defmethod jm_glClipPlanef_2 ((this JOGL11) l_plane l_equation)
  (let ()
    (cl-block jreturn
        (jm_glClipPlanef_2 (JR.lexicalField this 'f_gl11) l_plane l_equation))))

    
(unless (fboundp 'jm_glColor4ub_4) (cl-defgeneric jm_glColor4ub_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColor4ub_4 ((this JOGL11) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (jm_glColor4ub_4 (JR.lexicalField this 'f_gl11) l_red l_green l_blue l_alpha))))

    
(unless (fboundp 'jm_glColorPointer_4) (cl-defgeneric jm_glColorPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColorPointer_4 ((this JOGL11) l_size l_type l_stride l_offset)
  (let ()
    (cl-block jreturn
        (jm_glColorPointer_4 (JR.lexicalField this 'f_gl11) l_size l_type l_stride l_offset))))

    
(unless (fboundp 'jm_glDeleteBuffers_3) (cl-defgeneric jm_glDeleteBuffers_3 (this p1 p2 p3)))
(cl-defmethod jm_glDeleteBuffers_3 ((this JOGL11) l_n l_buffers l_offset)
  (let ()
    (cl-block jreturn
        (jm_glDeleteBuffers_3 (JR.lexicalField this 'f_gl11) l_n l_buffers l_offset))))

    
(unless (fboundp 'jm_glDeleteBuffers_2) (cl-defgeneric jm_glDeleteBuffers_2 (this p1 p2)))
(cl-defmethod jm_glDeleteBuffers_2 ((this JOGL11) l_n l_buffers)
  (let ()
    (cl-block jreturn
        (jm_glDeleteBuffers_2 (JR.lexicalField this 'f_gl11) l_n l_buffers))))

    
(unless (fboundp 'jm_glDrawElements_4) (cl-defgeneric jm_glDrawElements_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glDrawElements_4 ((this JOGL11) l_mode l_count l_type l_offset)
  (let ()
    (cl-block jreturn
        (jm_glDrawElements_4 (JR.lexicalField this 'f_gl11) l_mode l_count l_type l_offset))))

    
(unless (fboundp 'jm_glGenBuffers_3) (cl-defgeneric jm_glGenBuffers_3 (this p1 p2 p3)))
(cl-defmethod jm_glGenBuffers_3 ((this JOGL11) l_n l_buffers l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGenBuffers_3 (JR.lexicalField this 'f_gl11) l_n l_buffers l_offset))))

    
(unless (fboundp 'jm_glGenBuffers_2) (cl-defgeneric jm_glGenBuffers_2 (this p1 p2)))
(cl-defmethod jm_glGenBuffers_2 ((this JOGL11) l_n l_buffers)
  (let ()
    (cl-block jreturn
        (jm_glGenBuffers_2 (JR.lexicalField this 'f_gl11) l_n l_buffers))))

    
(unless (fboundp 'jm_glGetBufferParameteriv_4) (cl-defgeneric jm_glGetBufferParameteriv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetBufferParameteriv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetBufferParameteriv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetBufferParameteriv_3) (cl-defgeneric jm_glGetBufferParameteriv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetBufferParameteriv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetBufferParameteriv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glGetClipPlanef_3) (cl-defgeneric jm_glGetClipPlanef_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetClipPlanef_3 ((this JOGL11) l_pname l_eqn l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetClipPlanef_3 (JR.lexicalField this 'f_gl11) l_pname l_eqn l_offset))))

    
(unless (fboundp 'jm_glGetClipPlanef_2) (cl-defgeneric jm_glGetClipPlanef_2 (this p1 p2)))
(cl-defmethod jm_glGetClipPlanef_2 ((this JOGL11) l_pname l_eqn)
  (let ()
    (cl-block jreturn
        (jm_glGetClipPlanef_2 (JR.lexicalField this 'f_gl11) l_pname l_eqn))))

    
(unless (fboundp 'jm_glGetFloatv_3) (cl-defgeneric jm_glGetFloatv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetFloatv_3 ((this JOGL11) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetFloatv_3 (JR.lexicalField this 'f_gl11) l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetFloatv_2) (cl-defgeneric jm_glGetFloatv_2 (this p1 p2)))
(cl-defmethod jm_glGetFloatv_2 ((this JOGL11) l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetFloatv_2 (JR.lexicalField this 'f_gl11) l_pname l_params))))

    
(unless (fboundp 'jm_glGetLightfv_4) (cl-defgeneric jm_glGetLightfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetLightfv_4 ((this JOGL11) l_light l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetLightfv_4 (JR.lexicalField this 'f_gl11) l_light l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetLightfv_3) (cl-defgeneric jm_glGetLightfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetLightfv_3 ((this JOGL11) l_light l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetLightfv_3 (JR.lexicalField this 'f_gl11) l_light l_pname l_params))))

    
(unless (fboundp 'jm_glGetMaterialfv_4) (cl-defgeneric jm_glGetMaterialfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetMaterialfv_4 ((this JOGL11) l_face l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetMaterialfv_4 (JR.lexicalField this 'f_gl11) l_face l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetMaterialfv_3) (cl-defgeneric jm_glGetMaterialfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetMaterialfv_3 ((this JOGL11) l_face l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetMaterialfv_3 (JR.lexicalField this 'f_gl11) l_face l_pname l_params))))

    
(unless (fboundp 'jm_glGetTexEnviv_4) (cl-defgeneric jm_glGetTexEnviv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetTexEnviv_4 ((this JOGL11) l_env l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetTexEnviv_4 (JR.lexicalField this 'f_gl11) l_env l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetTexEnviv_3) (cl-defgeneric jm_glGetTexEnviv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetTexEnviv_3 ((this JOGL11) l_env l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetTexEnviv_3 (JR.lexicalField this 'f_gl11) l_env l_pname l_params))))

    
(unless (fboundp 'jm_glGetTexParameterfv_4) (cl-defgeneric jm_glGetTexParameterfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetTexParameterfv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetTexParameterfv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetTexParameterfv_3) (cl-defgeneric jm_glGetTexParameterfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetTexParameterfv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetTexParameterfv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glGetTexParameteriv_4) (cl-defgeneric jm_glGetTexParameteriv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGetTexParameteriv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetTexParameteriv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetTexParameteriv_3) (cl-defgeneric jm_glGetTexParameteriv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetTexParameteriv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetTexParameteriv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glIsBuffer_1) (cl-defgeneric jm_glIsBuffer_1 (this p1)))
(cl-defmethod jm_glIsBuffer_1 ((this JOGL11) l_buffer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_glIsBuffer_1 (JR.lexicalField this 'f_gl11) l_buffer)))))

    
(unless (fboundp 'jm_glIsEnabled_1) (cl-defgeneric jm_glIsEnabled_1 (this p1)))
(cl-defmethod jm_glIsEnabled_1 ((this JOGL11) l_cap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_glIsEnabled_1 (JR.lexicalField this 'f_gl11) l_cap)))))

    
(unless (fboundp 'jm_glIsTexture_1) (cl-defgeneric jm_glIsTexture_1 (this p1)))
(cl-defmethod jm_glIsTexture_1 ((this JOGL11) l_texture)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_glIsTexture_1 (JR.lexicalField this 'f_gl11) l_texture)))))

    
(unless (fboundp 'jm_glNormalPointer_3) (cl-defgeneric jm_glNormalPointer_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormalPointer_3 ((this JOGL11) l_type l_stride l_offset)
  (let ()
    (cl-block jreturn
        (jm_glNormalPointer_3 (JR.lexicalField this 'f_gl11) l_type l_stride l_offset))))

    
(unless (fboundp 'jm_glPointParameterf_2) (cl-defgeneric jm_glPointParameterf_2 (this p1 p2)))
(cl-defmethod jm_glPointParameterf_2 ((this JOGL11) l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glPointParameterf_2 (JR.lexicalField this 'f_gl11) l_pname l_param))))

    
(unless (fboundp 'jm_glPointParameterfv_3) (cl-defgeneric jm_glPointParameterfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glPointParameterfv_3 ((this JOGL11) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glPointParameterfv_3 (JR.lexicalField this 'f_gl11) l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glPointParameterfv_2) (cl-defgeneric jm_glPointParameterfv_2 (this p1 p2)))
(cl-defmethod jm_glPointParameterfv_2 ((this JOGL11) l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glPointParameterfv_2 (JR.lexicalField this 'f_gl11) l_pname l_params))))

    
(unless (fboundp 'jm_glTexCoordPointer_4) (cl-defgeneric jm_glTexCoordPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexCoordPointer_4 ((this JOGL11) l_size l_type l_stride l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexCoordPointer_4 (JR.lexicalField this 'f_gl11) l_size l_type l_stride l_offset))))

    
(unless (fboundp 'jm_glTexEnvi_3) (cl-defgeneric jm_glTexEnvi_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvi_3 ((this JOGL11) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glTexEnvi_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_param))))

    
(unless (fboundp 'jm_glTexEnviv_4) (cl-defgeneric jm_glTexEnviv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexEnviv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexEnviv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glTexEnviv_3) (cl-defgeneric jm_glTexEnviv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnviv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glTexEnviv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glTexParameterfv_4) (cl-defgeneric jm_glTexParameterfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexParameterfv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexParameterfv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glTexParameterfv_3) (cl-defgeneric jm_glTexParameterfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameterfv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glTexParameterfv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glTexParameteri_3) (cl-defgeneric jm_glTexParameteri_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameteri_3 ((this JOGL11) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glTexParameteri_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_param))))

    
(unless (fboundp 'jm_glTexParameteriv_4) (cl-defgeneric jm_glTexParameteriv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexParameteriv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexParameteriv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glTexParameteriv_3) (cl-defgeneric jm_glTexParameteriv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameteriv_3 ((this JOGL11) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glTexParameteriv_3 (JR.lexicalField this 'f_gl11) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glTexParameterxv_4) (cl-defgeneric jm_glTexParameterxv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexParameterxv_4 ((this JOGL11) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexParameteriv_4 (JR.lexicalField this 'f_gl11) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glVertexPointer_4) (cl-defgeneric jm_glVertexPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glVertexPointer_4 ((this JOGL11) l_size l_type l_stride l_offset)
  (let ()
    (cl-block jreturn
        (jm_glVertexPointer_4 (JR.lexicalField this 'f_gl11) l_size l_type l_stride l_offset))))
(JR.inheritStatics "JOGL11" "JOGL10")
(JR.inheritStatics "JOGL11" "GL11")


(JR.classPackage "JOGL11" "org.allbinary.opengles")

