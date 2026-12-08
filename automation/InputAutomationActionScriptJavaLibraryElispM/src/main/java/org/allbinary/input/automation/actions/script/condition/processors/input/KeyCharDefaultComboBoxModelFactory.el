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

(defclass KeyCharDefaultComboBoxModelFactory (JObject)
  ())

    
(defun KeyCharDefaultComboBoxModelFactory.jnew_0 ()
  (let ((this (make-instance 'KeyCharDefaultComboBoxModelFactory)))
    (KeyCharDefaultComboBoxModelFactory.jinit_0 this)
    this))

(defun KeyCharDefaultComboBoxModelFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeyCharDefaultComboBoxModelFactory.jm_getInstance_0 ()
  (let (l_defaultComboBoxModel l_keyArray l_nextKey l_keyStroke l_keyChar l_index)
    (cl-block jreturn
        (setf l_defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (setf l_keyArray (KeySingletonFactory.jm_getArray_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_keyArray))
                (cl-block jcontinue
            (setf l_nextKey (aref l_keyArray l_index))
            (setf l_keyStroke (KeyStroke.jm_getKeyStroke_2 (jm_intValue_0 l_nextKey) 0))
            (setf l_keyChar (KeyStrokeMap.jm_getChar_1 l_keyStroke))
            (jm_addElement_1 l_defaultComboBoxModel (JR.charString l_keyChar)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_defaultComboBoxModel))))


(JR.classPackage "KeyCharDefaultComboBoxModelFactory" "org.allbinary.input.automation.actions.script.condition.processors.input")

