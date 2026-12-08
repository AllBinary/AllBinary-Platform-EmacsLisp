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
;;;; package org.allbinary.logic.visual.dhtml.style

(defclass StylesData (JObject)
  ((f_NAME :initform nil)))

(defvar StylesData.jcell_instance :jnone)
(defun StylesData.jstatic_instance ()
  (when (eq StylesData.jcell_instance :jnone) (setq StylesData.jcell_instance nil) (setq StylesData.jcell_instance (StylesData.jnew_0)))
  StylesData.jcell_instance)
(defun StylesData.jset_instance (value) (setq StylesData.jcell_instance value))
(gv-define-simple-setter StylesData.jstatic_instance StylesData.jset_instance)

    
(defun StylesData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StylesData.jstatic_instance)))))

    
(defun StylesData.jnew_0 ()
  (let ((this (make-instance 'StylesData)))
    (StylesData.jinit_0 this)
    this))

(defun StylesData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STYLES_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StylesData" "org.allbinary.logic.visual.dhtml.style")

