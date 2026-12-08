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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(defclass LogoData (JObject)
  ((f_NAME :initform nil)
   (f_IMAGEPATH :initform nil)
   (f_IMAGEFILENAME :initform nil)
   (f_IMAGE :initform nil)))

(defvar LogoData.jcell_instance :jnone)
(defun LogoData.jstatic_instance ()
  (when (eq LogoData.jcell_instance :jnone) (setq LogoData.jcell_instance nil) (setq LogoData.jcell_instance (LogoData.jnew_0)))
  LogoData.jcell_instance)
(defun LogoData.jset_instance (value) (setq LogoData.jcell_instance value))
(gv-define-simple-setter LogoData.jstatic_instance LogoData.jset_instance)

    
(defun LogoData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogoData.jstatic_instance)))))

    
(defun LogoData.jnew_0 ()
  (let ((this (make-instance 'LogoData)))
    (LogoData.jinit_0 this)
    this))

(defun LogoData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "LOGO_NAME")
    (setf (slot-value this 'f_IMAGEPATH) "LOGO_IMAGE_PATH")
    (setf (slot-value this 'f_IMAGEFILENAME) "LOGO_IMAGE_FILE_NAME")
    (setf (slot-value this 'f_IMAGE) "LOGO_IMAGE")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "LogoData" "org.allbinary.logic.visual.transform.template.customizer.widgets.logo")

