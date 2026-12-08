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
;;;; package org.allbinary.logic.visual.dhtml.style.css.property.font

(defclass FontFamilyData (JObject)
  ((f_NAME :initform nil)
   (f_VALUE :initform nil)))

(defvar FontFamilyData.jcell_instance :jnone)
(defun FontFamilyData.jstatic_instance ()
  (when (eq FontFamilyData.jcell_instance :jnone) (setq FontFamilyData.jcell_instance nil) (setq FontFamilyData.jcell_instance (FontFamilyData.jnew_0)))
  FontFamilyData.jcell_instance)
(defun FontFamilyData.jset_instance (value) (setq FontFamilyData.jcell_instance value))
(gv-define-simple-setter FontFamilyData.jstatic_instance FontFamilyData.jset_instance)

    
(defun FontFamilyData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FontFamilyData.jstatic_instance)))))

    
(defun FontFamilyData.jnew_0 ()
  (let ((this (make-instance 'FontFamilyData)))
    (FontFamilyData.jinit_0 this)
    this))

(defun FontFamilyData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "FONT_FAMILY_NAME")
    (setf (slot-value this 'f_VALUE) "font-family")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "FontFamilyData" "org.allbinary.logic.visual.dhtml.style.css.property.font")

