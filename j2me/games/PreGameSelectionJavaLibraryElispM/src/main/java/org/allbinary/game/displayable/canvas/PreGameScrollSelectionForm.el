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
;;;; package org.allbinary.game.displayable.canvas

(defclass PreGameScrollSelectionForm (ScrollCurrentSelectionForm)
  ())

    
(defun PreGameScrollSelectionForm.jnew_5 (l_title l_items l_formPaintableFactory l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'PreGameScrollSelectionForm)))
    (PreGameScrollSelectionForm.jinit_5 this l_title l_items l_formPaintableFactory l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun PreGameScrollSelectionForm.jinit_5 (this l_title l_items l_formPaintableFactory l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ScrollCurrentSelectionForm" 8 this l_title l_items l_formPaintableFactory 0 3 nil l_backgroundBasicColor l_foregroundBasicColor) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this PreGameScrollSelectionForm) l_rectangle)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_init_2) this l_rectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_TEMP_HORIZONTAL_FORM)))))
(JR.inheritStatics "PreGameScrollSelectionForm" "ScrollCurrentSelectionForm")


(JR.classPackage "PreGameScrollSelectionForm" "org.allbinary.game.displayable.canvas")

