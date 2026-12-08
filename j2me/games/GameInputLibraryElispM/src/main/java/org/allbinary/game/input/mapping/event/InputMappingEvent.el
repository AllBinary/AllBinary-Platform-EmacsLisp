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
;;;; package org.allbinary.game.input.mapping.event

(defclass InputMappingEvent (AllBinaryEventObject)
  ((f_inputToGameKeyMapping :initform nil)))

    
(defun InputMappingEvent.jnew_1 (l_anyType)
  (let ((this (make-instance 'InputMappingEvent)))
    (InputMappingEvent.jinit_1 this l_anyType)
    this))

(defun InputMappingEvent.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    (setf (slot-value this 'f_inputToGameKeyMapping) (InputToGameKeyMapping.jm_getNullInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_setInputToGameKeyMapping_1) (cl-defgeneric jm_setInputToGameKeyMapping_1 (this p1)))
(cl-defmethod jm_setInputToGameKeyMapping_1 ((this InputMappingEvent) l_inputToGameKeyMapping)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputToGameKeyMapping) l_inputToGameKeyMapping))))

    
(unless (fboundp 'jm_getInputToGameKeyMapping_0) (cl-defgeneric jm_getInputToGameKeyMapping_0 (this)))
(cl-defmethod jm_getInputToGameKeyMapping_0 ((this InputMappingEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputToGameKeyMapping)))))
(JR.inheritStatics "InputMappingEvent" "AllBinaryEventObject")


(JR.classPackage "InputMappingEvent" "org.allbinary.game.input.mapping.event")

