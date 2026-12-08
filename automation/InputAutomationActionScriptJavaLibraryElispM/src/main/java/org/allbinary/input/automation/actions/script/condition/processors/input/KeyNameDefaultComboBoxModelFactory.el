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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass KeyNameDefaultComboBoxModelFactory (JObject)
  ())

    
(defun KeyNameDefaultComboBoxModelFactory.jnew_0 ()
  (let ((this (make-instance 'KeyNameDefaultComboBoxModelFactory)))
    (KeyNameDefaultComboBoxModelFactory.jinit_0 this)
    this))

(defun KeyNameDefaultComboBoxModelFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeyNameDefaultComboBoxModelFactory.jm_getInstance_0 ()
  (let (l_defaultComboBoxModel l_keyArray l_keyAsString l_index)
    (cl-block jreturn
        (setf l_defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (setf l_keyArray (KeySingletonFactory.jm_getArray_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_keyArray))
                (cl-block jcontinue
            (setf l_keyAsString (KeyEvent.jm_getKeyText_1 (aref l_keyArray l_index)))
            (jm_addElement_1 l_defaultComboBoxModel l_keyAsString))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_defaultComboBoxModel))))


(JR.classPackage "KeyNameDefaultComboBoxModelFactory" "org.allbinary.input.automation.actions.script.condition.processors.input")

