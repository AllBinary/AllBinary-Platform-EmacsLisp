;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.graphics.threed

;SWTWithoutJOGL
(defclass SWTJOGLProcessor (JObject)
  ((f_glHolder :initform nil)))

(JR.registerInterfaces (quote SWTJOGLProcessor) (quote (Runnable )))

(defvar SWTJOGLProcessor.jcell_instance :jnone)
(defun SWTJOGLProcessor.jstatic_instance ()
  (when (eq SWTJOGLProcessor.jcell_instance :jnone) (setq SWTJOGLProcessor.jcell_instance nil) (setq SWTJOGLProcessor.jcell_instance (SWTJOGLProcessor.jnew_0)))
  SWTJOGLProcessor.jcell_instance)
(defun SWTJOGLProcessor.jset_instance (value) (setq SWTJOGLProcessor.jcell_instance value))
(gv-define-simple-setter SWTJOGLProcessor.jstatic_instance SWTJOGLProcessor.jset_instance)

(defun SWTJOGLProcessor.jnew_0 ()
  (let ((this (make-instance 'SWTJOGLProcessor)))
    (SWTJOGLProcessor.jinit_0 this)
    this))

(defun SWTJOGLProcessor.jinit_0 (this)
    (setf (slot-value this 'f_glHolder) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_renderer) 
  (let ()
    (cl-block jreturn nil))))) (JR.superInit "GLHolder" 0 janon ) janon))
  this)

    
(defun SWTJOGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SWTJOGLProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this SWTJOGLProcessor) l_display l_comp)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isHolderCreated_0) (cl-defgeneric jm_isHolderCreated_0 (this)))
(cl-defmethod jm_isHolderCreated_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_glHolder) 'f_isCreated)))))

    
(unless (fboundp 'jm_setRenderer_1) (cl-defgeneric jm_setRenderer_1 (this p1)))
(cl-defmethod jm_setRenderer_1 ((this SWTJOGLProcessor) l_renderer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isJOGL_0) (cl-defgeneric jm_isJOGL_0 (this)))
(cl-defmethod jm_isJOGL_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_createSurface_0) (cl-defgeneric jm_createSurface_0 (this)))
(cl-defmethod jm_createSurface_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSurfaceCreated_0) (cl-defgeneric jm_onSurfaceCreated_0 (this)))
(cl-defmethod jm_onSurfaceCreated_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSurfaceChangedForEvent_1) (cl-defgeneric jm_onSurfaceChangedForEvent_1 (this p1)))
(cl-defmethod jm_onSurfaceChangedForEvent_1 ((this SWTJOGLProcessor) l_event)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSurfaceChanged_0) (cl-defgeneric jm_onSurfaceChanged_0 (this)))
(cl-defmethod jm_onSurfaceChanged_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSurfaceChangedWH_2) (cl-defgeneric jm_onSurfaceChangedWH_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceChangedWH_2 ((this SWTJOGLProcessor) l_width l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addListener_0) (cl-defgeneric jm_addListener_0 (this)))
(cl-defmethod jm_addListener_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addListeners_1) (cl-defgeneric jm_addListeners_1 (this p1)))
(cl-defmethod jm_addListeners_1 ((this SWTJOGLProcessor) l_midlet)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this SWTJOGLProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setCustom_3) (cl-defgeneric jm_setCustom_3 (this p1 p2 p3)))
(cl-defmethod jm_setCustom_3 ((this SWTJOGLProcessor) l_width l_height l_ratio)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setRatioProcessor_1) (cl-defgeneric jm_setRatioProcessor_1 (this p1)))
(cl-defmethod jm_setRatioProcessor_1 ((this SWTJOGLProcessor) l_ratioProcessor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_charWidth_2) (cl-defgeneric jm_charWidth_2 (this p1 p2)))
(cl-defmethod jm_charWidth_2 ((this SWTJOGLProcessor) l_font l_ch)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_charsWidth_4) (cl-defgeneric jm_charsWidth_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_charsWidth_4 ((this SWTJOGLProcessor) l_font l_ch l_offset l_length)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_stringWidth_2) (cl-defgeneric jm_stringWidth_2 (this p1 p2)))
(cl-defmethod jm_stringWidth_2 ((this SWTJOGLProcessor) l_font l_str)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_substringWidth_4) (cl-defgeneric jm_substringWidth_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_substringWidth_4 ((this SWTJOGLProcessor) l_font l_str l_offset l_len)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "SWTJOGLProcessor" "Runnable")


(JR.classPackage "SWTJOGLProcessor" "org.allbinary.graphics.threed")

(defclass JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1 (GLHolder) ((jcallbacks :initform [])))
(JR.defmethod jm_run_1 ((this JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1) l_renderer) (funcall (aref (slot-value this 'jcallbacks) 0) this l_renderer))

