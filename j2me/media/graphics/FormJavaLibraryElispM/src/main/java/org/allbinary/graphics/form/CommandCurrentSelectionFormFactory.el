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

(defclass CommandCurrentSelectionFormFactory (JObject)
  ())

(defun CommandCurrentSelectionFormFactory.jnew_0 ()
  (let ((this (make-instance 'CommandCurrentSelectionFormFactory)))
    (CommandCurrentSelectionFormFactory.jinit_0 this)
    this))

(defun CommandCurrentSelectionFormFactory.jinit_0 (this)
  this)

    
(defun CommandCurrentSelectionFormFactory.jm_getInstance_8 (l_title l_items l_rectangle l_formType l_border l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_scrollSelectionForm)
    (cl-block jreturn
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (TouchFeatureFactory.jm_getInstance_0) 'f_TOUCH_ENABLED))
            (progn
            (setf l_scrollSelectionForm (CommandCurrentSelectionForm.jnew_6 l_title l_items l_border l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor))
            (jm_init_2 l_scrollSelectionForm l_rectangle l_formType)
            (cl-return-from jreturn l_scrollSelectionForm))
            (progn
            (cl-return-from jreturn (ScrollSelectionFormNoneFactory.jm_getInstance_0)))))))


(JR.classPackage "CommandCurrentSelectionFormFactory" "org.allbinary.graphics.form")

