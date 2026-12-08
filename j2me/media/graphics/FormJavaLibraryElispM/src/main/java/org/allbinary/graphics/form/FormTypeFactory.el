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
;;;; package org.allbinary.graphics.form

(defclass FormTypeFactory (JObject)
  ((f_UNK :initform nil)
   (f_NULL_FORM_TYPE :initform nil)
   (f_TEMP_HORIZONTAL_FORM :initform nil)
   (f_HORIZONTAL_FORM :initform nil)
   (f_VERTICAL_CENTER_FORM :initform nil)))

(defvar FormTypeFactory.jcell_instance :jnone)
(defun FormTypeFactory.jstatic_instance ()
  (when (eq FormTypeFactory.jcell_instance :jnone) (setq FormTypeFactory.jcell_instance nil) (setq FormTypeFactory.jcell_instance (FormTypeFactory.jnew_0)))
  FormTypeFactory.jcell_instance)
(defun FormTypeFactory.jset_instance (value) (setq FormTypeFactory.jcell_instance value))
(gv-define-simple-setter FormTypeFactory.jstatic_instance FormTypeFactory.jset_instance)

(defun FormTypeFactory.jnew_0 ()
  (let ((this (make-instance 'FormTypeFactory)))
    (FormTypeFactory.jinit_0 this)
    this))

(defun FormTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_UNK) "Unknown FormType")
    (setf (slot-value this 'f_NULL_FORM_TYPE) (FormType.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))
    (setf (slot-value this 'f_TEMP_HORIZONTAL_FORM) (FormType.jnew_1 "TempHorizontal"))
    (setf (slot-value this 'f_HORIZONTAL_FORM) (FormType.jnew_1 "Horizontal"))
    (setf (slot-value this 'f_VERTICAL_CENTER_FORM) (FormType.jnew_1 "Vertical"))
  this)

    
(defun FormTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FormTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getFormType_0) (cl-defgeneric jm_getFormType_0 (this)))
(cl-defmethod jm_getFormType_0 ((this FormTypeFactory))
  (let (l_displayInfo l_formType)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_formType nil)
        (if (jm_isPortrait_0 l_displayInfo)
            (progn
            (setf l_formType (JR.lexicalField this 'f_VERTICAL_CENTER_FORM)))
            (progn
            (setf l_formType (JR.lexicalField this 'f_HORIZONTAL_FORM))))
        (cl-return-from jreturn l_formType))))


(JR.classPackage "FormTypeFactory" "org.allbinary.graphics.form")

