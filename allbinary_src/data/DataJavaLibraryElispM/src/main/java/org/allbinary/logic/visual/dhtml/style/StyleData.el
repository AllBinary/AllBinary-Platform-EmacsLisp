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

(defclass StyleData (JObject)
  ((f_NAME :initform nil)
   (f_NAMEMAXLEN :initform 0)))

(defvar StyleData.jcell_instance :jnone)
(defun StyleData.jstatic_instance ()
  (when (eq StyleData.jcell_instance :jnone) (setq StyleData.jcell_instance nil) (setq StyleData.jcell_instance (StyleData.jnew_0)))
  StyleData.jcell_instance)
(defun StyleData.jset_instance (value) (setq StyleData.jcell_instance value))
(gv-define-simple-setter StyleData.jstatic_instance StyleData.jset_instance)

    
(defun StyleData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StyleData.jstatic_instance)))))

    
(defun StyleData.jnew_0 ()
  (let ((this (make-instance 'StyleData)))
    (StyleData.jinit_0 this)
    this))

(defun StyleData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STYLE_NAME")
    (setf (slot-value this 'f_NAMEMAXLEN) 255)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StyleData" "org.allbinary.logic.visual.dhtml.style")

