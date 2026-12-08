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

;JOGLEToKhronosGL10
(defclass JOGL10 (JObject)
  ((f_RED :initform nil)
   (f_GREEN :initform nil)
   (f_BLUE :initform nil)
   (f_ALPHA :initform nil)
   (f_PNAME :initform nil)
   (f__PNAME :initform nil)
   (f_PARAM :initform nil)
   (f_PARAMS :initform nil)
   (f_LIGHT :initform nil)
   (f_FACE :initform nil)
   (f_TARGET :initform nil)
   (f_gl10 :initform nil)
   (f_glu :initform nil)
   (f_GL_LINE :initform 0)
   (f_GL_QUAD_STRIP :initform 0)))

(JR.registerInterfaces (quote JOGL10) (quote (GL10 )))

    
(defun JOGL10.jnew_2 (l_gl l_gl2)
  (let ((this (make-instance 'JOGL10)))
    (JOGL10.jinit_2 this l_gl l_gl2)
    this))

(defun JOGL10.jinit_2 (this l_gl l_gl2)
    (setf (slot-value this 'f_RED) "red: ")
    (setf (slot-value this 'f_GREEN) " green: ")
    (setf (slot-value this 'f_BLUE) " blue: ")
    (setf (slot-value this 'f_ALPHA) " alpha: ")
    (setf (slot-value this 'f_PNAME) "pname: ")
    (setf (slot-value this 'f__PNAME) " pname: ")
    (setf (slot-value this 'f_PARAM) " param: ")
    (setf (slot-value this 'f_PARAMS) " params: ")
    (setf (slot-value this 'f_LIGHT) "light: ")
    (setf (slot-value this 'f_FACE) "face: ")
    (setf (slot-value this 'f_TARGET) "target: ")
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gl10) l_gl2)
        (setf (JR.lexicalField this 'f_glu) (GLU.jm_createGLU_1 (JR.lexicalField this 'f_gl10)))
        (setf (JR.lexicalField this 'f_GL_LINE) (GL2.jstatic_GL_LINE))
        (setf (JR.lexicalField this 'f_GL_QUAD_STRIP) (GL2.jstatic_GL_QUAD_STRIP))))
  this)

    
(unless (fboundp 'jm_getJOGLGL_0) (cl-defgeneric jm_getJOGLGL_0 (this)))
(cl-defmethod jm_getJOGLGL_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glActiveTexture_1) (cl-defgeneric jm_glActiveTexture_1 (this p1)))
(cl-defmethod jm_glActiveTexture_1 ((this JOGL10) l_texture)
  (let ()
    (cl-block jreturn
        (jm_glActiveTexture_1 (JR.lexicalField this 'f_gl10) l_texture))))

    
(unless (fboundp 'jm_glAlphaFunc_2) (cl-defgeneric jm_glAlphaFunc_2 (this p1 p2)))
(cl-defmethod jm_glAlphaFunc_2 ((this JOGL10) l_func l_ref)
  (let ()
    (cl-block jreturn
        (jm_glAlphaFunc_2 (JR.lexicalField this 'f_gl10) l_func l_ref))))

    
(unless (fboundp 'jm_glBindTexture_2) (cl-defgeneric jm_glBindTexture_2 (this p1 p2)))
(cl-defmethod jm_glBindTexture_2 ((this JOGL10) l_target l_texture)
  (let ()
    (cl-block jreturn
        (jm_glBindTexture_2 (JR.lexicalField this 'f_gl10) l_target l_texture))))

    
(unless (fboundp 'jm_glBlendFunc_2) (cl-defgeneric jm_glBlendFunc_2 (this p1 p2)))
(cl-defmethod jm_glBlendFunc_2 ((this JOGL10) l_sfactor l_dfactor)
  (let ()
    (cl-block jreturn
        (jm_glBlendFunc_2 (JR.lexicalField this 'f_gl10) l_sfactor l_dfactor))))

    
(unless (fboundp 'jm_glClear_1) (cl-defgeneric jm_glClear_1 (this p1)))
(cl-defmethod jm_glClear_1 ((this JOGL10) l_mask)
  (let ()
    (cl-block jreturn
        (jm_glClear_1 (JR.lexicalField this 'f_gl10) l_mask))))

    
(unless (fboundp 'jm_glClearColor_4) (cl-defgeneric jm_glClearColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glClearColor_4 ((this JOGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (jm_glClearColor_4 (JR.lexicalField this 'f_gl10) l_red l_green l_blue l_alpha))))

    
(unless (fboundp 'jm_glClearDepthf_1) (cl-defgeneric jm_glClearDepthf_1 (this p1)))
(cl-defmethod jm_glClearDepthf_1 ((this JOGL10) l_depth)
  (let ()
    (cl-block jreturn
        (jm_glClearDepthf_1 (JR.lexicalField this 'f_gl10) l_depth))))

    
(unless (fboundp 'jm_glClearStencil_1) (cl-defgeneric jm_glClearStencil_1 (this p1)))
(cl-defmethod jm_glClearStencil_1 ((this JOGL10) l_s)
  (let ()
    (cl-block jreturn
        (jm_glClearStencil_1 (JR.lexicalField this 'f_gl10) l_s))))

    
(unless (fboundp 'jm_glClientActiveTexture_1) (cl-defgeneric jm_glClientActiveTexture_1 (this p1)))
(cl-defmethod jm_glClientActiveTexture_1 ((this JOGL10) l_texture)
  (let ()
    (cl-block jreturn
        (jm_glClientActiveTexture_1 (JR.lexicalField this 'f_gl10) l_texture))))

    
(unless (fboundp 'jm_glColor4f_4) (cl-defgeneric jm_glColor4f_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColor4f_4 ((this JOGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (jm_glColor4f_4 (JR.lexicalField this 'f_gl10) l_red l_green l_blue l_alpha))))

    
(unless (fboundp 'jm_glColorMask_4) (cl-defgeneric jm_glColorMask_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColorMask_4 ((this JOGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (jm_glColorMask_4 (JR.lexicalField this 'f_gl10) l_red l_green l_blue l_alpha))))

    
(unless (fboundp 'jm_glColorPointer_4) (cl-defgeneric jm_glColorPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColorPointer_4 ((this JOGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (jm_glColorPointer_4 (JR.lexicalField this 'f_gl10) l_size l_type l_stride l_pointer))))

    
(unless (fboundp 'jm_glCompressedTexImage2D_8) (cl-defgeneric jm_glCompressedTexImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCompressedTexImage2D_8 ((this JOGL10) l_target l_level l_internalformat l_width l_height l_border l_imageSize l_data)
  (let ()
    (cl-block jreturn
        (jm_glCompressedTexImage2D_8 (JR.lexicalField this 'f_gl10) l_target l_level l_internalformat l_width l_height l_border l_imageSize l_data))))

    
(unless (fboundp 'jm_glCompressedTexSubImage2D_9) (cl-defgeneric jm_glCompressedTexSubImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glCompressedTexSubImage2D_9 ((this JOGL10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_imageSize l_data)
  (let ()
    (cl-block jreturn
        (jm_glCompressedTexSubImage2D_9 (JR.lexicalField this 'f_gl10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_imageSize l_data))))

    
(unless (fboundp 'jm_glCopyTexImage2D_8) (cl-defgeneric jm_glCopyTexImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCopyTexImage2D_8 ((this JOGL10) l_target l_level l_internalformat l_x l_y l_width l_height l_border)
  (let ()
    (cl-block jreturn
        (jm_glCopyTexImage2D_8 (JR.lexicalField this 'f_gl10) l_target l_level l_internalformat l_x l_y l_width l_height l_border))))

    
(unless (fboundp 'jm_glCopyTexSubImage2D_8) (cl-defgeneric jm_glCopyTexSubImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCopyTexSubImage2D_8 ((this JOGL10) l_target l_level l_xoffset l_yoffset l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (jm_glCopyTexSubImage2D_8 (JR.lexicalField this 'f_gl10) l_target l_level l_xoffset l_yoffset l_x l_y l_width l_height))))

    
(unless (fboundp 'jm_glCullFace_1) (cl-defgeneric jm_glCullFace_1 (this p1)))
(cl-defmethod jm_glCullFace_1 ((this JOGL10) l_mode)
  (let ()
    (cl-block jreturn
        (jm_glCullFace_1 (JR.lexicalField this 'f_gl10) l_mode))))

    
(unless (fboundp 'jm_glDeleteTextures_3) (cl-defgeneric jm_glDeleteTextures_3 (this p1 p2 p3)))
(cl-defmethod jm_glDeleteTextures_3 ((this JOGL10) l_n l_textures l_offset)
  (let ()
    (cl-block jreturn
        (jm_glDeleteTextures_3 (JR.lexicalField this 'f_gl10) l_n l_textures l_offset))))

    
(unless (fboundp 'jm_glDeleteTextures_2) (cl-defgeneric jm_glDeleteTextures_2 (this p1 p2)))
(cl-defmethod jm_glDeleteTextures_2 ((this JOGL10) l_n l_textures)
  (let ()
    (cl-block jreturn
        (jm_glDeleteTextures_2 (JR.lexicalField this 'f_gl10) l_n l_textures))))

    
(unless (fboundp 'jm_glDepthFunc_1) (cl-defgeneric jm_glDepthFunc_1 (this p1)))
(cl-defmethod jm_glDepthFunc_1 ((this JOGL10) l_func)
  (let ()
    (cl-block jreturn
        (jm_glDepthFunc_1 (JR.lexicalField this 'f_gl10) l_func))))

    
(unless (fboundp 'jm_glDepthMask_1) (cl-defgeneric jm_glDepthMask_1 (this p1)))
(cl-defmethod jm_glDepthMask_1 ((this JOGL10) l_flag)
  (let ()
    (cl-block jreturn
        (jm_glDepthMask_1 (JR.lexicalField this 'f_gl10) l_flag))))

    
(unless (fboundp 'jm_glDepthRangef_2) (cl-defgeneric jm_glDepthRangef_2 (this p1 p2)))
(cl-defmethod jm_glDepthRangef_2 ((this JOGL10) l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (jm_glDepthRangef_2 (JR.lexicalField this 'f_gl10) l_zNear l_zFar))))

    
(unless (fboundp 'jm_glDisable_1) (cl-defgeneric jm_glDisable_1 (this p1)))
(cl-defmethod jm_glDisable_1 ((this JOGL10) l_cap)
  (let ()
    (cl-block jreturn
        (jm_glDisable_1 (JR.lexicalField this 'f_gl10) l_cap))))

    
(unless (fboundp 'jm_glDisableClientState_1) (cl-defgeneric jm_glDisableClientState_1 (this p1)))
(cl-defmethod jm_glDisableClientState_1 ((this JOGL10) l_array)
  (let ()
    (cl-block jreturn
        (jm_glDisableClientState_1 (JR.lexicalField this 'f_gl10) l_array))))

    
(unless (fboundp 'jm_glDrawArrays_3) (cl-defgeneric jm_glDrawArrays_3 (this p1 p2 p3)))
(cl-defmethod jm_glDrawArrays_3 ((this JOGL10) l_mode l_first l_count)
  (let ()
    (cl-block jreturn
        (jm_glDrawArrays_3 (JR.lexicalField this 'f_gl10) l_mode l_first l_count))))

    
(unless (fboundp 'jm_glDrawElements_4) (cl-defgeneric jm_glDrawElements_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glDrawElements_4 ((this JOGL10) l_mode l_count l_type l_indices)
  (let ()
    (cl-block jreturn
        (jm_glDrawElements_4 (JR.lexicalField this 'f_gl10) l_mode l_count l_type l_indices))))

    
(unless (fboundp 'jm_glEnable_1) (cl-defgeneric jm_glEnable_1 (this p1)))
(cl-defmethod jm_glEnable_1 ((this JOGL10) l_cap)
  (let ()
    (cl-block jreturn
        (jm_glEnable_1 (JR.lexicalField this 'f_gl10) l_cap))))

    
(unless (fboundp 'jm_glEnableClientState_1) (cl-defgeneric jm_glEnableClientState_1 (this p1)))
(cl-defmethod jm_glEnableClientState_1 ((this JOGL10) l_array)
  (let ()
    (cl-block jreturn
        (jm_glEnableClientState_1 (JR.lexicalField this 'f_gl10) l_array))))

    
(unless (fboundp 'jm_glFinish_0) (cl-defgeneric jm_glFinish_0 (this)))
(cl-defmethod jm_glFinish_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glFinish_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glFlush_0) (cl-defgeneric jm_glFlush_0 (this)))
(cl-defmethod jm_glFlush_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glFlush_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glFogf_2) (cl-defgeneric jm_glFogf_2 (this p1 p2)))
(cl-defmethod jm_glFogf_2 ((this JOGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glFogf_2 (JR.lexicalField this 'f_gl10) l_pname l_param))))

    
(unless (fboundp 'jm_glFogfv_3) (cl-defgeneric jm_glFogfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glFogfv_3 ((this JOGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glFogfv_3 (JR.lexicalField this 'f_gl10) l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glFogfv_2) (cl-defgeneric jm_glFogfv_2 (this p1 p2)))
(cl-defmethod jm_glFogfv_2 ((this JOGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glFogfv_2 (JR.lexicalField this 'f_gl10) l_pname l_params))))

    
(unless (fboundp 'jm_glFrontFace_1) (cl-defgeneric jm_glFrontFace_1 (this p1)))
(cl-defmethod jm_glFrontFace_1 ((this JOGL10) l_mode)
  (let ()
    (cl-block jreturn
        (jm_glFrontFace_1 (JR.lexicalField this 'f_gl10) l_mode))))

    
(unless (fboundp 'jm_glFrustumf_6) (cl-defgeneric jm_glFrustumf_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glFrustumf_6 ((this JOGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (jm_glFrustumf_6 (JR.lexicalField this 'f_gl10) l_left l_right l_bottom l_top l_zNear l_zFar))))

    
(unless (fboundp 'jm_glGenTextures_3) (cl-defgeneric jm_glGenTextures_3 (this p1 p2 p3)))
(cl-defmethod jm_glGenTextures_3 ((this JOGL10) l_n l_textures l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGenTextures_3 (JR.lexicalField this 'f_gl10) l_n l_textures l_offset))))

    
(unless (fboundp 'jm_glGenTextures_2) (cl-defgeneric jm_glGenTextures_2 (this p1 p2)))
(cl-defmethod jm_glGenTextures_2 ((this JOGL10) l_n l_textures)
  (let ()
    (cl-block jreturn
        (jm_glGenTextures_2 (JR.lexicalField this 'f_gl10) l_n l_textures))))

    
(unless (fboundp 'jm_glGetError_0) (cl-defgeneric jm_glGetError_0 (this)))
(cl-defmethod jm_glGetError_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_glGetError_0 (JR.lexicalField this 'f_gl10))))))

    
(unless (fboundp 'jm_glGetIntegerv_3) (cl-defgeneric jm_glGetIntegerv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetIntegerv_3 ((this JOGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glGetIntegerv_3 (JR.lexicalField this 'f_gl10) l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glGetIntegerv_2) (cl-defgeneric jm_glGetIntegerv_2 (this p1 p2)))
(cl-defmethod jm_glGetIntegerv_2 ((this JOGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glGetIntegerv_2 (JR.lexicalField this 'f_gl10) l_pname l_params))))

    
(unless (fboundp 'jm_glGetString_1) (cl-defgeneric jm_glGetString_1 (this p1)))
(cl-defmethod jm_glGetString_1 ((this JOGL10) l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_glGetString_1 (JR.lexicalField this 'f_gl10) l_name)))))

    
(unless (fboundp 'jm_glHint_2) (cl-defgeneric jm_glHint_2 (this p1 p2)))
(cl-defmethod jm_glHint_2 ((this JOGL10) l_target l_mode)
  (let ()
    (cl-block jreturn
        (jm_glHint_2 (JR.lexicalField this 'f_gl10) l_target l_mode))))

    
(unless (fboundp 'jm_glLightModelf_2) (cl-defgeneric jm_glLightModelf_2 (this p1 p2)))
(cl-defmethod jm_glLightModelf_2 ((this JOGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glLightModelf_2 (JR.lexicalField this 'f_gl10) l_pname l_param))))

    
(unless (fboundp 'jm_glLightModelfv_3) (cl-defgeneric jm_glLightModelfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightModelfv_3 ((this JOGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glLightModelfv_3 (JR.lexicalField this 'f_gl10) l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glLightModelfv_2) (cl-defgeneric jm_glLightModelfv_2 (this p1 p2)))
(cl-defmethod jm_glLightModelfv_2 ((this JOGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glLightModelfv_2 (JR.lexicalField this 'f_gl10) l_pname l_params))))

    
(unless (fboundp 'jm_glLightf_3) (cl-defgeneric jm_glLightf_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightf_3 ((this JOGL10) l_light l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glLightf_3 (JR.lexicalField this 'f_gl10) l_light l_pname l_param))))

    
(unless (fboundp 'jm_glLightfv_4) (cl-defgeneric jm_glLightfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glLightfv_4 ((this JOGL10) l_light l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glLightfv_4 (JR.lexicalField this 'f_gl10) l_light l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glLightfv_3) (cl-defgeneric jm_glLightfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightfv_3 ((this JOGL10) l_light l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glLightfv_3 (JR.lexicalField this 'f_gl10) l_light l_pname l_params))))

    
(unless (fboundp 'jm_glLineWidth_1) (cl-defgeneric jm_glLineWidth_1 (this p1)))
(cl-defmethod jm_glLineWidth_1 ((this JOGL10) l_width)
  (let ()
    (cl-block jreturn
        (jm_glLineWidth_1 (JR.lexicalField this 'f_gl10) l_width))))

    
(unless (fboundp 'jm_glLoadIdentity_0) (cl-defgeneric jm_glLoadIdentity_0 (this)))
(cl-defmethod jm_glLoadIdentity_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glLoadIdentity_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glLoadMatrixf_2) (cl-defgeneric jm_glLoadMatrixf_2 (this p1 p2)))
(cl-defmethod jm_glLoadMatrixf_2 ((this JOGL10) l_m l_offset)
  (let ()
    (cl-block jreturn
        (jm_glLoadMatrixf_2 (JR.lexicalField this 'f_gl10) l_m l_offset))))

    
(unless (fboundp 'jm_glLoadMatrixf_1) (cl-defgeneric jm_glLoadMatrixf_1 (this p1)))
(cl-defmethod jm_glLoadMatrixf_1 ((this JOGL10) l_m)
  (let ()
    (cl-block jreturn
        (jm_glLoadMatrixf_1 (JR.lexicalField this 'f_gl10) l_m))))

    
(unless (fboundp 'jm_glLogicOp_1) (cl-defgeneric jm_glLogicOp_1 (this p1)))
(cl-defmethod jm_glLogicOp_1 ((this JOGL10) l_opcode)
  (let ()
    (cl-block jreturn
        (jm_glLogicOp_1 (JR.lexicalField this 'f_gl10) l_opcode))))

    
(unless (fboundp 'jm_glMaterialf_3) (cl-defgeneric jm_glMaterialf_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialf_3 ((this JOGL10) l_face l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glMaterialf_3 (JR.lexicalField this 'f_gl10) l_face l_pname l_param))))

    
(unless (fboundp 'jm_glMaterialfv_4) (cl-defgeneric jm_glMaterialfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glMaterialfv_4 ((this JOGL10) l_face l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glMaterialfv_4 (JR.lexicalField this 'f_gl10) l_face l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glMaterialfv_3) (cl-defgeneric jm_glMaterialfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialfv_3 ((this JOGL10) l_face l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glMaterialfv_3 (JR.lexicalField this 'f_gl10) l_face l_pname l_params))))

    
(unless (fboundp 'jm_glMatrixMode_1) (cl-defgeneric jm_glMatrixMode_1 (this p1)))
(cl-defmethod jm_glMatrixMode_1 ((this JOGL10) l_mode)
  (let ()
    (cl-block jreturn
        (jm_glMatrixMode_1 (JR.lexicalField this 'f_gl10) l_mode))))

    
(unless (fboundp 'jm_glMultMatrixf_2) (cl-defgeneric jm_glMultMatrixf_2 (this p1 p2)))
(cl-defmethod jm_glMultMatrixf_2 ((this JOGL10) l_m l_offset)
  (let ()
    (cl-block jreturn
        (jm_glMultMatrixf_2 (JR.lexicalField this 'f_gl10) l_m l_offset))))

    
(unless (fboundp 'jm_glMultMatrixf_1) (cl-defgeneric jm_glMultMatrixf_1 (this p1)))
(cl-defmethod jm_glMultMatrixf_1 ((this JOGL10) l_m)
  (let ()
    (cl-block jreturn
        (jm_glMultMatrixf_1 (JR.lexicalField this 'f_gl10) l_m))))

    
(unless (fboundp 'jm_glMultiTexCoord4f_5) (cl-defgeneric jm_glMultiTexCoord4f_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_glMultiTexCoord4f_5 ((this JOGL10) l_target l_s l_t l_r l_q)
  (let ()
    (cl-block jreturn
        (jm_glMultiTexCoord4f_5 (JR.lexicalField this 'f_gl10) l_target l_s l_t l_r l_q))))

    
(unless (fboundp 'jm_glNormal3f_3) (cl-defgeneric jm_glNormal3f_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormal3f_3 ((this JOGL10) l_nx l_ny l_nz)
  (let ()
    (cl-block jreturn
        (jm_glNormal3f_3 (JR.lexicalField this 'f_gl10) l_nx l_ny l_nz))))

    
(unless (fboundp 'jm_glNormalPointer_3) (cl-defgeneric jm_glNormalPointer_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormalPointer_3 ((this JOGL10) l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (jm_glNormalPointer_3 (JR.lexicalField this 'f_gl10) l_type l_stride l_pointer))))

    
(unless (fboundp 'jm_glOrthof_6) (cl-defgeneric jm_glOrthof_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glOrthof_6 ((this JOGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (jm_glOrthof_6 (JR.lexicalField this 'f_gl10) l_left l_right l_bottom l_top l_zNear l_zFar))))

    
(unless (fboundp 'jm_glPixelStorei_2) (cl-defgeneric jm_glPixelStorei_2 (this p1 p2)))
(cl-defmethod jm_glPixelStorei_2 ((this JOGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glPixelStorei_2 (JR.lexicalField this 'f_gl10) l_pname l_param))))

    
(unless (fboundp 'jm_glPointSize_1) (cl-defgeneric jm_glPointSize_1 (this p1)))
(cl-defmethod jm_glPointSize_1 ((this JOGL10) l_size)
  (let ()
    (cl-block jreturn
        (jm_glPointSize_1 (JR.lexicalField this 'f_gl10) l_size))))

    
(unless (fboundp 'jm_glPolygonOffset_2) (cl-defgeneric jm_glPolygonOffset_2 (this p1 p2)))
(cl-defmethod jm_glPolygonOffset_2 ((this JOGL10) l_factor l_units)
  (let ()
    (cl-block jreturn
        (jm_glPolygonOffset_2 (JR.lexicalField this 'f_gl10) l_factor l_units))))

    
(unless (fboundp 'jm_glPopMatrix_0) (cl-defgeneric jm_glPopMatrix_0 (this)))
(cl-defmethod jm_glPopMatrix_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glPopMatrix_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glPushMatrix_0) (cl-defgeneric jm_glPushMatrix_0 (this)))
(cl-defmethod jm_glPushMatrix_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glPushMatrix_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glReadPixels_7) (cl-defgeneric jm_glReadPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_glReadPixels_7 ((this JOGL10) l_x l_y l_width l_height l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (jm_glReadPixels_7 (JR.lexicalField this 'f_gl10) l_x l_y l_width l_height l_format l_type l_pixels))))

    
(unless (fboundp 'jm_glRotatef_4) (cl-defgeneric jm_glRotatef_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glRotatef_4 ((this JOGL10) l_angle l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_glRotatef_4 (JR.lexicalField this 'f_gl10) l_angle l_x l_y l_z))))

    
(unless (fboundp 'jm_glRotatex_4) (cl-defgeneric jm_glRotatex_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glRotatex_4 ((this JOGL10) l_angle l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_glRotatef_4 (JR.lexicalField this 'f_gl10) l_angle l_x l_y l_z))))

    
(unless (fboundp 'jm_glSampleCoverage_2) (cl-defgeneric jm_glSampleCoverage_2 (this p1 p2)))
(cl-defmethod jm_glSampleCoverage_2 ((this JOGL10) l_value l_invert)
  (let ()
    (cl-block jreturn
        (jm_glSampleCoverage_2 (JR.lexicalField this 'f_gl10) l_value l_invert))))

    
(unless (fboundp 'jm_glScalef_3) (cl-defgeneric jm_glScalef_3 (this p1 p2 p3)))
(cl-defmethod jm_glScalef_3 ((this JOGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_glScalef_3 (JR.lexicalField this 'f_gl10) l_x l_y l_z))))

    
(unless (fboundp 'jm_glScalex_3) (cl-defgeneric jm_glScalex_3 (this p1 p2 p3)))
(cl-defmethod jm_glScalex_3 ((this JOGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_glScalef_3 (JR.lexicalField this 'f_gl10) l_x l_y l_z))))

    
(unless (fboundp 'jm_glScissor_4) (cl-defgeneric jm_glScissor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glScissor_4 ((this JOGL10) l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (jm_glScissor_4 (JR.lexicalField this 'f_gl10) l_x l_y l_width l_height))))

    
(unless (fboundp 'jm_glShadeModel_1) (cl-defgeneric jm_glShadeModel_1 (this p1)))
(cl-defmethod jm_glShadeModel_1 ((this JOGL10) l_mode)
  (let ()
    (cl-block jreturn
        (jm_glShadeModel_1 (JR.lexicalField this 'f_gl10) l_mode))))

    
(unless (fboundp 'jm_glStencilFunc_3) (cl-defgeneric jm_glStencilFunc_3 (this p1 p2 p3)))
(cl-defmethod jm_glStencilFunc_3 ((this JOGL10) l_func l_ref l_mask)
  (let ()
    (cl-block jreturn
        (jm_glStencilFunc_3 (JR.lexicalField this 'f_gl10) l_func l_ref l_mask))))

    
(unless (fboundp 'jm_glStencilMask_1) (cl-defgeneric jm_glStencilMask_1 (this p1)))
(cl-defmethod jm_glStencilMask_1 ((this JOGL10) l_mask)
  (let ()
    (cl-block jreturn
        (jm_glStencilMask_1 (JR.lexicalField this 'f_gl10) l_mask))))

    
(unless (fboundp 'jm_glStencilOp_3) (cl-defgeneric jm_glStencilOp_3 (this p1 p2 p3)))
(cl-defmethod jm_glStencilOp_3 ((this JOGL10) l_fail l_zfail l_zpass)
  (let ()
    (cl-block jreturn
        (jm_glStencilOp_3 (JR.lexicalField this 'f_gl10) l_fail l_zfail l_zpass))))

    
(unless (fboundp 'jm_glTexCoordPointer_4) (cl-defgeneric jm_glTexCoordPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexCoordPointer_4 ((this JOGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (jm_glTexCoordPointer_4 (JR.lexicalField this 'f_gl10) l_size l_type l_stride l_pointer))))

    
(unless (fboundp 'jm_glTexEnvf_3) (cl-defgeneric jm_glTexEnvf_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvf_3 ((this JOGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glTexEnvf_3 (JR.lexicalField this 'f_gl10) l_target l_pname l_param))))

    
(unless (fboundp 'jm_glTexEnvfv_4) (cl-defgeneric jm_glTexEnvfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexEnvfv_4 ((this JOGL10) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (jm_glTexEnvfv_4 (JR.lexicalField this 'f_gl10) l_target l_pname l_params l_offset))))

    
(unless (fboundp 'jm_glTexEnvfv_3) (cl-defgeneric jm_glTexEnvfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvfv_3 ((this JOGL10) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (jm_glTexEnvfv_3 (JR.lexicalField this 'f_gl10) l_target l_pname l_params))))

    
(unless (fboundp 'jm_glTexImage2D_9) (cl-defgeneric jm_glTexImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glTexImage2D_9 ((this JOGL10) l_target l_level l_internalformat l_width l_height l_border l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (jm_glTexImage2D_9 (JR.lexicalField this 'f_gl10) l_target l_level l_internalformat l_width l_height l_border l_format l_type l_pixels))))

    
(unless (fboundp 'jm_glTexParameterf_3) (cl-defgeneric jm_glTexParameterf_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameterf_3 ((this JOGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glTexParameterf_3 (JR.lexicalField this 'f_gl10) l_target l_pname l_param))))

    
(unless (fboundp 'jm_glTexParameteri_3) (cl-defgeneric jm_glTexParameteri_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameteri_3 ((this JOGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (jm_glTexParameteri_3 (JR.lexicalField this 'f_gl10) l_target l_pname l_param))))

    
(unless (fboundp 'jm_glTexSubImage2D_9) (cl-defgeneric jm_glTexSubImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glTexSubImage2D_9 ((this JOGL10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (jm_glTexSubImage2D_9 (JR.lexicalField this 'f_gl10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_type l_pixels))))

    
(unless (fboundp 'jm_glTranslatef_3) (cl-defgeneric jm_glTranslatef_3 (this p1 p2 p3)))
(cl-defmethod jm_glTranslatef_3 ((this JOGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_glTranslatef_3 (JR.lexicalField this 'f_gl10) l_x l_y l_z))))

    
(unless (fboundp 'jm_glVertexPointer_4) (cl-defgeneric jm_glVertexPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glVertexPointer_4 ((this JOGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (jm_glVertexPointer_4 (JR.lexicalField this 'f_gl10) l_size l_type l_stride l_pointer))))

    
(unless (fboundp 'jm_glViewport_4) (cl-defgeneric jm_glViewport_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glViewport_4 ((this JOGL10) l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (jm_glViewport_4 (JR.lexicalField this 'f_gl10) l_x l_y l_width l_height))))

    
(unless (fboundp 'jm_glBegin_1) (cl-defgeneric jm_glBegin_1 (this p1)))
(cl-defmethod jm_glBegin_1 ((this JOGL10) l_i)
  (let ()
    (cl-block jreturn
        (jm_glBegin_1 (JR.lexicalField this 'f_gl10) l_i))))

    
(unless (fboundp 'jm_glEnd_0) (cl-defgeneric jm_glEnd_0 (this)))
(cl-defmethod jm_glEnd_0 ((this JOGL10))
  (let ()
    (cl-block jreturn
        (jm_glEnd_0 (JR.lexicalField this 'f_gl10)))))

    
(unless (fboundp 'jm_glVertex3f_3) (cl-defgeneric jm_glVertex3f_3 (this p1 p2 p3)))
(cl-defmethod jm_glVertex3f_3 ((this JOGL10) l_f l_f2 l_f3)
  (let ()
    (cl-block jreturn
        (jm_glVertex3f_3 (JR.lexicalField this 'f_gl10) l_f l_f2 l_f3))))

    
(unless (fboundp 'jm_glPolygonMode_2) (cl-defgeneric jm_glPolygonMode_2 (this p1 p2)))
(cl-defmethod jm_glPolygonMode_2 ((this JOGL10) l_i l_i1)
  (let ()
    (cl-block jreturn
        (jm_glPolygonMode_2 (JR.lexicalField this 'f_gl10) l_i l_i1))))
(JR.inheritStatics "JOGL10" "GL10")


(JR.classPackage "JOGL10" "org.allbinary.opengles")

