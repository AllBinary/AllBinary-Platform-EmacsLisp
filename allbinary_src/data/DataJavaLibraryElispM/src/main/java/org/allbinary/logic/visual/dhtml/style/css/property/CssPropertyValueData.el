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

(defclass CssPropertyValueData (JObject)
  ((f_NAME :initform nil)))

(defvar CssPropertyValueData.jcell_instance :jnone)
(defun CssPropertyValueData.jstatic_instance ()
  (when (eq CssPropertyValueData.jcell_instance :jnone) (setq CssPropertyValueData.jcell_instance nil) (setq CssPropertyValueData.jcell_instance (CssPropertyValueData.jnew_0)))
  CssPropertyValueData.jcell_instance)
(defun CssPropertyValueData.jset_instance (value) (setq CssPropertyValueData.jcell_instance value))
(gv-define-simple-setter CssPropertyValueData.jstatic_instance CssPropertyValueData.jset_instance)

    
(defun CssPropertyValueData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CssPropertyValueData.jstatic_instance)))))

    
(defun CssPropertyValueData.jnew_0 ()
  (let ((this (make-instance 'CssPropertyValueData)))
    (CssPropertyValueData.jinit_0 this)
    this))

(defun CssPropertyValueData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "CSS_PROPERTY_VALUE")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CssPropertyValueData" "org.allbinary.logic.visual.dhtml.style.css.property")

