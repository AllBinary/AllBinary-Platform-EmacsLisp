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

(defclass FontFamilyView (CssPropertyView)
  ())

    
(defun FontFamilyView.jnew_0 ()
  (let ((this (make-instance 'FontFamilyView)))
    (FontFamilyView.jinit_0 this)
    this))

(defun FontFamilyView.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CssPropertyView" 1 this (CssProperty.jnew_1 (slot-value (FontFamilyData.jm_getInstance_0) 'f_VALUE))) nil)))
  this)

    
(defun FontFamilyView.jnew_1 (l_node)
  (let ((this (make-instance 'FontFamilyView)))
    (FontFamilyView.jinit_1 this l_node)
    this))

(defun FontFamilyView.jinit_1 (this l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CssPropertyView" 1 this (CssProperty.jnew_1 l_node)) nil)))
  this)
(JR.inheritStatics "FontFamilyView" "CssPropertyView")


(JR.classPackage "FontFamilyView" "org.allbinary.logic.visual.dhtml.style.css.property.font")

