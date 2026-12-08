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
;;;; package org.allbinary.logic.visual.dhtml.style.css.property

(defclass CssPropertyData (JObject)
  ((f_NAME :initform nil)
   (f_VALUES :initform nil)))

(defvar CssPropertyData.jcell_instance :jnone)
(defun CssPropertyData.jstatic_instance ()
  (when (eq CssPropertyData.jcell_instance :jnone) (setq CssPropertyData.jcell_instance nil) (setq CssPropertyData.jcell_instance (CssPropertyData.jnew_0)))
  CssPropertyData.jcell_instance)
(defun CssPropertyData.jset_instance (value) (setq CssPropertyData.jcell_instance value))
(gv-define-simple-setter CssPropertyData.jstatic_instance CssPropertyData.jset_instance)

    
(defun CssPropertyData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CssPropertyData.jstatic_instance)))))

    
(defun CssPropertyData.jnew_0 ()
  (let ((this (make-instance 'CssPropertyData)))
    (CssPropertyData.jinit_0 this)
    this))

(defun CssPropertyData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "CSS_PROPERTY_NAME")
    (setf (slot-value this 'f_VALUES) "CSS_PROPERTY_VALUES")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CssPropertyData" "org.allbinary.logic.visual.dhtml.style.css.property")

