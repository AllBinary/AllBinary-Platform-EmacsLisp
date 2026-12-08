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
;;;; package org.allbinary.canvas

(defclass SpecialMessageUtil (JObject)
  ())

(defvar SpecialMessageUtil.jcell_SINGLETON :jnone)
(defun SpecialMessageUtil.jstatic_SINGLETON ()
  (when (eq SpecialMessageUtil.jcell_SINGLETON :jnone) (setq SpecialMessageUtil.jcell_SINGLETON nil) (setq SpecialMessageUtil.jcell_SINGLETON (SpecialMessageUtil.jnew_0)))
  SpecialMessageUtil.jcell_SINGLETON)
(defun SpecialMessageUtil.jset_SINGLETON (value) (setq SpecialMessageUtil.jcell_SINGLETON value))
(gv-define-simple-setter SpecialMessageUtil.jstatic_SINGLETON SpecialMessageUtil.jset_SINGLETON)

(defun SpecialMessageUtil.jnew_0 ()
  (let ((this (make-instance 'SpecialMessageUtil)))
    (SpecialMessageUtil.jinit_0 this)
    this))

(defun SpecialMessageUtil.jinit_0 (this)
  this)

    
(defun SpecialMessageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpecialMessageUtil.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this SpecialMessageUtil))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (Memory.jm_getInfo_0))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_toString_0 (GameStatisticsFactory.jm_getInstance_0)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer " Option: ")
        (if (jm_isDefault_1 (Features.jm_getInstance_0) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AUTO_SELECT))
            (progn
            (jm_append_1 l_stringBuffer (jm_getName_0 (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AUTO_SELECT))))
            (progn
            (jm_append_1 l_stringBuffer (jm_getName_0 (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_MINIMUM)))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "SpecialMessageUtil" "org.allbinary.canvas")

