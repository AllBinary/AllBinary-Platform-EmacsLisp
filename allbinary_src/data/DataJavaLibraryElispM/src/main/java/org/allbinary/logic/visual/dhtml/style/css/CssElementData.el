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
;;;; package org.allbinary.logic.visual.dhtml.style.css

(defclass CssElementData (JObject)
  ((f_NAME :initform nil)))

(defvar CssElementData.jcell_instance :jnone)
(defun CssElementData.jstatic_instance ()
  (when (eq CssElementData.jcell_instance :jnone) (setq CssElementData.jcell_instance nil) (setq CssElementData.jcell_instance (CssElementData.jnew_0)))
  CssElementData.jcell_instance)
(defun CssElementData.jset_instance (value) (setq CssElementData.jcell_instance value))
(gv-define-simple-setter CssElementData.jstatic_instance CssElementData.jset_instance)

    
(defun CssElementData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CssElementData.jstatic_instance)))))

    
(defun CssElementData.jnew_0 ()
  (let ((this (make-instance 'CssElementData)))
    (CssElementData.jinit_0 this)
    this))

(defun CssElementData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "CSS_ELEMENT_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CssElementData" "org.allbinary.logic.visual.dhtml.style.css")

