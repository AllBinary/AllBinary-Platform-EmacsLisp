;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.device

(defclass NullGL10 (JObject)
  ())

(JR.registerInterfaces (quote NullGL10) (quote (GL10 )))

(defvar NullGL10.jcell_NULL_GL10 :jnone)
(defun NullGL10.jstatic_NULL_GL10 ()
  (when (eq NullGL10.jcell_NULL_GL10 :jnone) (setq NullGL10.jcell_NULL_GL10 nil) (setq NullGL10.jcell_NULL_GL10 (NullGL10.jnew_0)))
  NullGL10.jcell_NULL_GL10)
(defun NullGL10.jset_NULL_GL10 (value) (setq NullGL10.jcell_NULL_GL10 value))
(gv-define-simple-setter NullGL10.jstatic_NULL_GL10 NullGL10.jset_NULL_GL10)

(defun NullGL10.jnew_0 ()
  (let ((this (make-instance 'NullGL10)))
    (NullGL10.jinit_0 this)
    this))

(defun NullGL10.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_glActiveTexture_1) (cl-defgeneric jm_glActiveTexture_1 (this p1)))
(cl-defmethod jm_glActiveTexture_1 ((this NullGL10) l_texture)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glAlphaFunc_2) (cl-defgeneric jm_glAlphaFunc_2 (this p1 p2)))
(cl-defmethod jm_glAlphaFunc_2 ((this NullGL10) l_func l_ref)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glAlphaFuncx_2) (cl-defgeneric jm_glAlphaFuncx_2 (this p1 p2)))
(cl-defmethod jm_glAlphaFuncx_2 ((this NullGL10) l_func l_ref)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glBindTexture_2) (cl-defgeneric jm_glBindTexture_2 (this p1 p2)))
(cl-defmethod jm_glBindTexture_2 ((this NullGL10) l_target l_texture)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glBlendFunc_2) (cl-defgeneric jm_glBlendFunc_2 (this p1 p2)))
(cl-defmethod jm_glBlendFunc_2 ((this NullGL10) l_sfactor l_dfactor)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glClear_1) (cl-defgeneric jm_glClear_1 (this p1)))
(cl-defmethod jm_glClear_1 ((this NullGL10) l_mask)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glClearColor_4) (cl-defgeneric jm_glClearColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glClearColor_4 ((this NullGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glClearColorx_4) (cl-defgeneric jm_glClearColorx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glClearColorx_4 ((this NullGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glClearDepthf_1) (cl-defgeneric jm_glClearDepthf_1 (this p1)))
(cl-defmethod jm_glClearDepthf_1 ((this NullGL10) l_depth)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glClearDepthx_1) (cl-defgeneric jm_glClearDepthx_1 (this p1)))
(cl-defmethod jm_glClearDepthx_1 ((this NullGL10) l_depth)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glClearStencil_1) (cl-defgeneric jm_glClearStencil_1 (this p1)))
(cl-defmethod jm_glClearStencil_1 ((this NullGL10) l_s)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glClientActiveTexture_1) (cl-defgeneric jm_glClientActiveTexture_1 (this p1)))
(cl-defmethod jm_glClientActiveTexture_1 ((this NullGL10) l_texture)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glColor4f_4) (cl-defgeneric jm_glColor4f_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColor4f_4 ((this NullGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glColor4x_4) (cl-defgeneric jm_glColor4x_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColor4x_4 ((this NullGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glColorMask_4) (cl-defgeneric jm_glColorMask_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColorMask_4 ((this NullGL10) l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glColorPointer_4) (cl-defgeneric jm_glColorPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glColorPointer_4 ((this NullGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glCompressedTexImage2D_8) (cl-defgeneric jm_glCompressedTexImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCompressedTexImage2D_8 ((this NullGL10) l_target l_level l_internalformat l_width l_height l_border l_imageSize l_data)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glCompressedTexSubImage2D_9) (cl-defgeneric jm_glCompressedTexSubImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glCompressedTexSubImage2D_9 ((this NullGL10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_imageSize l_data)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glCopyTexImage2D_8) (cl-defgeneric jm_glCopyTexImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCopyTexImage2D_8 ((this NullGL10) l_target l_level l_internalformat l_x l_y l_width l_height l_border)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glCopyTexSubImage2D_8) (cl-defgeneric jm_glCopyTexSubImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_glCopyTexSubImage2D_8 ((this NullGL10) l_target l_level l_xoffset l_yoffset l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glCullFace_1) (cl-defgeneric jm_glCullFace_1 (this p1)))
(cl-defmethod jm_glCullFace_1 ((this NullGL10) l_mode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDeleteTextures_3) (cl-defgeneric jm_glDeleteTextures_3 (this p1 p2 p3)))
(cl-defmethod jm_glDeleteTextures_3 ((this NullGL10) l_n l_textures l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDeleteTextures_2) (cl-defgeneric jm_glDeleteTextures_2 (this p1 p2)))
(cl-defmethod jm_glDeleteTextures_2 ((this NullGL10) l_n l_textures)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDepthFunc_1) (cl-defgeneric jm_glDepthFunc_1 (this p1)))
(cl-defmethod jm_glDepthFunc_1 ((this NullGL10) l_func)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDepthMask_1) (cl-defgeneric jm_glDepthMask_1 (this p1)))
(cl-defmethod jm_glDepthMask_1 ((this NullGL10) l_flag)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDepthRangef_2) (cl-defgeneric jm_glDepthRangef_2 (this p1 p2)))
(cl-defmethod jm_glDepthRangef_2 ((this NullGL10) l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDepthRangex_2) (cl-defgeneric jm_glDepthRangex_2 (this p1 p2)))
(cl-defmethod jm_glDepthRangex_2 ((this NullGL10) l_zNear l_zFar)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glDisable_1) (cl-defgeneric jm_glDisable_1 (this p1)))
(cl-defmethod jm_glDisable_1 ((this NullGL10) l_cap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDisableClientState_1) (cl-defgeneric jm_glDisableClientState_1 (this p1)))
(cl-defmethod jm_glDisableClientState_1 ((this NullGL10) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDrawArrays_3) (cl-defgeneric jm_glDrawArrays_3 (this p1 p2 p3)))
(cl-defmethod jm_glDrawArrays_3 ((this NullGL10) l_mode l_first l_count)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glDrawElements_4) (cl-defgeneric jm_glDrawElements_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glDrawElements_4 ((this NullGL10) l_mode l_count l_type l_indices)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glEnable_1) (cl-defgeneric jm_glEnable_1 (this p1)))
(cl-defmethod jm_glEnable_1 ((this NullGL10) l_cap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glEnableClientState_1) (cl-defgeneric jm_glEnableClientState_1 (this p1)))
(cl-defmethod jm_glEnableClientState_1 ((this NullGL10) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFinish_0) (cl-defgeneric jm_glFinish_0 (this)))
(cl-defmethod jm_glFinish_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFlush_0) (cl-defgeneric jm_glFlush_0 (this)))
(cl-defmethod jm_glFlush_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFogf_2) (cl-defgeneric jm_glFogf_2 (this p1 p2)))
(cl-defmethod jm_glFogf_2 ((this NullGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFogfv_3) (cl-defgeneric jm_glFogfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glFogfv_3 ((this NullGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFogfv_2) (cl-defgeneric jm_glFogfv_2 (this p1 p2)))
(cl-defmethod jm_glFogfv_2 ((this NullGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFogx_2) (cl-defgeneric jm_glFogx_2 (this p1 p2)))
(cl-defmethod jm_glFogx_2 ((this NullGL10) l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glFogxv_3) (cl-defgeneric jm_glFogxv_3 (this p1 p2 p3)))
(cl-defmethod jm_glFogxv_3 ((this NullGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glFogxv_2) (cl-defgeneric jm_glFogxv_2 (this p1 p2)))
(cl-defmethod jm_glFogxv_2 ((this NullGL10) l_pname l_params)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glFrontFace_1) (cl-defgeneric jm_glFrontFace_1 (this p1)))
(cl-defmethod jm_glFrontFace_1 ((this NullGL10) l_mode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFrustumf_6) (cl-defgeneric jm_glFrustumf_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glFrustumf_6 ((this NullGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glFrustumx_6) (cl-defgeneric jm_glFrustumx_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glFrustumx_6 ((this NullGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glGenTextures_3) (cl-defgeneric jm_glGenTextures_3 (this p1 p2 p3)))
(cl-defmethod jm_glGenTextures_3 ((this NullGL10) l_n l_textures l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glGenTextures_2) (cl-defgeneric jm_glGenTextures_2 (this p1 p2)))
(cl-defmethod jm_glGenTextures_2 ((this NullGL10) l_n l_textures)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glGetError_0) (cl-defgeneric jm_glGetError_0 (this)))
(cl-defmethod jm_glGetError_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_glGetIntegerv_3) (cl-defgeneric jm_glGetIntegerv_3 (this p1 p2 p3)))
(cl-defmethod jm_glGetIntegerv_3 ((this NullGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glGetIntegerv_2) (cl-defgeneric jm_glGetIntegerv_2 (this p1 p2)))
(cl-defmethod jm_glGetIntegerv_2 ((this NullGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glGetString_1) (cl-defgeneric jm_glGetString_1 (this p1)))
(cl-defmethod jm_glGetString_1 ((this NullGL10) l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_glHint_2) (cl-defgeneric jm_glHint_2 (this p1 p2)))
(cl-defmethod jm_glHint_2 ((this NullGL10) l_target l_mode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightModelf_2) (cl-defgeneric jm_glLightModelf_2 (this p1 p2)))
(cl-defmethod jm_glLightModelf_2 ((this NullGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightModelfv_3) (cl-defgeneric jm_glLightModelfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightModelfv_3 ((this NullGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightModelfv_2) (cl-defgeneric jm_glLightModelfv_2 (this p1 p2)))
(cl-defmethod jm_glLightModelfv_2 ((this NullGL10) l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightModelx_2) (cl-defgeneric jm_glLightModelx_2 (this p1 p2)))
(cl-defmethod jm_glLightModelx_2 ((this NullGL10) l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLightModelxv_3) (cl-defgeneric jm_glLightModelxv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightModelxv_3 ((this NullGL10) l_pname l_params l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLightModelxv_2) (cl-defgeneric jm_glLightModelxv_2 (this p1 p2)))
(cl-defmethod jm_glLightModelxv_2 ((this NullGL10) l_pname l_params)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLightf_3) (cl-defgeneric jm_glLightf_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightf_3 ((this NullGL10) l_light l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightfv_4) (cl-defgeneric jm_glLightfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glLightfv_4 ((this NullGL10) l_light l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightfv_3) (cl-defgeneric jm_glLightfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightfv_3 ((this NullGL10) l_light l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLightx_3) (cl-defgeneric jm_glLightx_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightx_3 ((this NullGL10) l_light l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLightxv_4) (cl-defgeneric jm_glLightxv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glLightxv_4 ((this NullGL10) l_light l_pname l_params l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLightxv_3) (cl-defgeneric jm_glLightxv_3 (this p1 p2 p3)))
(cl-defmethod jm_glLightxv_3 ((this NullGL10) l_light l_pname l_params)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLineWidth_1) (cl-defgeneric jm_glLineWidth_1 (this p1)))
(cl-defmethod jm_glLineWidth_1 ((this NullGL10) l_width)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLineWidthx_1) (cl-defgeneric jm_glLineWidthx_1 (this p1)))
(cl-defmethod jm_glLineWidthx_1 ((this NullGL10) l_width)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLoadIdentity_0) (cl-defgeneric jm_glLoadIdentity_0 (this)))
(cl-defmethod jm_glLoadIdentity_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLoadMatrixf_2) (cl-defgeneric jm_glLoadMatrixf_2 (this p1 p2)))
(cl-defmethod jm_glLoadMatrixf_2 ((this NullGL10) l_m l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLoadMatrixf_1) (cl-defgeneric jm_glLoadMatrixf_1 (this p1)))
(cl-defmethod jm_glLoadMatrixf_1 ((this NullGL10) l_m)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glLoadMatrixx_2) (cl-defgeneric jm_glLoadMatrixx_2 (this p1 p2)))
(cl-defmethod jm_glLoadMatrixx_2 ((this NullGL10) l_m l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLoadMatrixx_1) (cl-defgeneric jm_glLoadMatrixx_1 (this p1)))
(cl-defmethod jm_glLoadMatrixx_1 ((this NullGL10) l_m)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glLogicOp_1) (cl-defgeneric jm_glLogicOp_1 (this p1)))
(cl-defmethod jm_glLogicOp_1 ((this NullGL10) l_opcode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMaterialf_3) (cl-defgeneric jm_glMaterialf_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialf_3 ((this NullGL10) l_face l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMaterialfv_4) (cl-defgeneric jm_glMaterialfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glMaterialfv_4 ((this NullGL10) l_face l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMaterialfv_3) (cl-defgeneric jm_glMaterialfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialfv_3 ((this NullGL10) l_face l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMaterialx_3) (cl-defgeneric jm_glMaterialx_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialx_3 ((this NullGL10) l_face l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glMaterialxv_4) (cl-defgeneric jm_glMaterialxv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glMaterialxv_4 ((this NullGL10) l_face l_pname l_params l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glMaterialxv_3) (cl-defgeneric jm_glMaterialxv_3 (this p1 p2 p3)))
(cl-defmethod jm_glMaterialxv_3 ((this NullGL10) l_face l_pname l_params)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glMatrixMode_1) (cl-defgeneric jm_glMatrixMode_1 (this p1)))
(cl-defmethod jm_glMatrixMode_1 ((this NullGL10) l_mode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMultMatrixf_2) (cl-defgeneric jm_glMultMatrixf_2 (this p1 p2)))
(cl-defmethod jm_glMultMatrixf_2 ((this NullGL10) l_m l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMultMatrixf_1) (cl-defgeneric jm_glMultMatrixf_1 (this p1)))
(cl-defmethod jm_glMultMatrixf_1 ((this NullGL10) l_m)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMultMatrixx_2) (cl-defgeneric jm_glMultMatrixx_2 (this p1 p2)))
(cl-defmethod jm_glMultMatrixx_2 ((this NullGL10) l_m l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glMultMatrixx_1) (cl-defgeneric jm_glMultMatrixx_1 (this p1)))
(cl-defmethod jm_glMultMatrixx_1 ((this NullGL10) l_m)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glMultiTexCoord4f_5) (cl-defgeneric jm_glMultiTexCoord4f_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_glMultiTexCoord4f_5 ((this NullGL10) l_target l_s l_t l_r l_q)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glMultiTexCoord4x_5) (cl-defgeneric jm_glMultiTexCoord4x_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_glMultiTexCoord4x_5 ((this NullGL10) l_target l_s l_t l_r l_q)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glNormal3f_3) (cl-defgeneric jm_glNormal3f_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormal3f_3 ((this NullGL10) l_nx l_ny l_nz)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glNormal3x_3) (cl-defgeneric jm_glNormal3x_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormal3x_3 ((this NullGL10) l_nx l_ny l_nz)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glNormalPointer_3) (cl-defgeneric jm_glNormalPointer_3 (this p1 p2 p3)))
(cl-defmethod jm_glNormalPointer_3 ((this NullGL10) l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glOrthof_6) (cl-defgeneric jm_glOrthof_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glOrthof_6 ((this NullGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glOrthox_6) (cl-defgeneric jm_glOrthox_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_glOrthox_6 ((this NullGL10) l_left l_right l_bottom l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glPixelStorei_2) (cl-defgeneric jm_glPixelStorei_2 (this p1 p2)))
(cl-defmethod jm_glPixelStorei_2 ((this NullGL10) l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glPointSize_1) (cl-defgeneric jm_glPointSize_1 (this p1)))
(cl-defmethod jm_glPointSize_1 ((this NullGL10) l_size)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glPointSizex_1) (cl-defgeneric jm_glPointSizex_1 (this p1)))
(cl-defmethod jm_glPointSizex_1 ((this NullGL10) l_size)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glPolygonOffset_2) (cl-defgeneric jm_glPolygonOffset_2 (this p1 p2)))
(cl-defmethod jm_glPolygonOffset_2 ((this NullGL10) l_factor l_units)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glPolygonOffsetx_2) (cl-defgeneric jm_glPolygonOffsetx_2 (this p1 p2)))
(cl-defmethod jm_glPolygonOffsetx_2 ((this NullGL10) l_factor l_units)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glPopMatrix_0) (cl-defgeneric jm_glPopMatrix_0 (this)))
(cl-defmethod jm_glPopMatrix_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glPushMatrix_0) (cl-defgeneric jm_glPushMatrix_0 (this)))
(cl-defmethod jm_glPushMatrix_0 ((this NullGL10))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glReadPixels_7) (cl-defgeneric jm_glReadPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_glReadPixels_7 ((this NullGL10) l_x l_y l_width l_height l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glRotatef_4) (cl-defgeneric jm_glRotatef_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glRotatef_4 ((this NullGL10) l_angle l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glRotatex_4) (cl-defgeneric jm_glRotatex_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glRotatex_4 ((this NullGL10) l_angle l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glSampleCoverage_2) (cl-defgeneric jm_glSampleCoverage_2 (this p1 p2)))
(cl-defmethod jm_glSampleCoverage_2 ((this NullGL10) l_value l_invert)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glSampleCoveragex_2) (cl-defgeneric jm_glSampleCoveragex_2 (this p1 p2)))
(cl-defmethod jm_glSampleCoveragex_2 ((this NullGL10) l_value l_invert)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glScalef_3) (cl-defgeneric jm_glScalef_3 (this p1 p2 p3)))
(cl-defmethod jm_glScalef_3 ((this NullGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glScalex_3) (cl-defgeneric jm_glScalex_3 (this p1 p2 p3)))
(cl-defmethod jm_glScalex_3 ((this NullGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glScissor_4) (cl-defgeneric jm_glScissor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glScissor_4 ((this NullGL10) l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glShadeModel_1) (cl-defgeneric jm_glShadeModel_1 (this p1)))
(cl-defmethod jm_glShadeModel_1 ((this NullGL10) l_mode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glStencilFunc_3) (cl-defgeneric jm_glStencilFunc_3 (this p1 p2 p3)))
(cl-defmethod jm_glStencilFunc_3 ((this NullGL10) l_func l_ref l_mask)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glStencilMask_1) (cl-defgeneric jm_glStencilMask_1 (this p1)))
(cl-defmethod jm_glStencilMask_1 ((this NullGL10) l_mask)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glStencilOp_3) (cl-defgeneric jm_glStencilOp_3 (this p1 p2 p3)))
(cl-defmethod jm_glStencilOp_3 ((this NullGL10) l_fail l_zfail l_zpass)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexCoordPointer_4) (cl-defgeneric jm_glTexCoordPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexCoordPointer_4 ((this NullGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexEnvf_3) (cl-defgeneric jm_glTexEnvf_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvf_3 ((this NullGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexEnvfv_4) (cl-defgeneric jm_glTexEnvfv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexEnvfv_4 ((this NullGL10) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexEnvfv_3) (cl-defgeneric jm_glTexEnvfv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvfv_3 ((this NullGL10) l_target l_pname l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexEnvx_3) (cl-defgeneric jm_glTexEnvx_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvx_3 ((this NullGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glTexEnvxv_4) (cl-defgeneric jm_glTexEnvxv_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexEnvxv_4 ((this NullGL10) l_target l_pname l_params l_offset)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glTexEnvxv_3) (cl-defgeneric jm_glTexEnvxv_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexEnvxv_3 ((this NullGL10) l_target l_pname l_params)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glTexImage2D_9) (cl-defgeneric jm_glTexImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glTexImage2D_9 ((this NullGL10) l_target l_level l_internalformat l_width l_height l_border l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexParameterf_3) (cl-defgeneric jm_glTexParameterf_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameterf_3 ((this NullGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTexParameterx_3) (cl-defgeneric jm_glTexParameterx_3 (this p1 p2 p3)))
(cl-defmethod jm_glTexParameterx_3 ((this NullGL10) l_target l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glTexSubImage2D_9) (cl-defgeneric jm_glTexSubImage2D_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_glTexSubImage2D_9 ((this NullGL10) l_target l_level l_xoffset l_yoffset l_width l_height l_format l_type l_pixels)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTranslatef_3) (cl-defgeneric jm_glTranslatef_3 (this p1 p2 p3)))
(cl-defmethod jm_glTranslatef_3 ((this NullGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glTranslatex_3) (cl-defgeneric jm_glTranslatex_3 (this p1 p2 p3)))
(cl-defmethod jm_glTranslatex_3 ((this NullGL10) l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glVertexPointer_4) (cl-defgeneric jm_glVertexPointer_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glVertexPointer_4 ((this NullGL10) l_size l_type l_stride l_pointer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))

    
(unless (fboundp 'jm_glViewport_4) (cl-defgeneric jm_glViewport_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glViewport_4 ((this NullGL10) l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))
(JR.inheritStatics "NullGL10" "GL10")


(JR.classPackage "NullGL10" "org.allbinary.device")

