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

(defclass InputAutomationTypeDefaultComboBoxModelFactory (JObject)
  ())

    
(defun InputAutomationTypeDefaultComboBoxModelFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationTypeDefaultComboBoxModelFactory)))
    (InputAutomationTypeDefaultComboBoxModelFactory.jinit_0 this)
    this))

(defun InputAutomationTypeDefaultComboBoxModelFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationTypeDefaultComboBoxModelFactory.jm_getInstance_0 ()
  (let (l_defaultComboBoxModel l_set l_nameArray l_size l_index)
    (cl-block jreturn
        (setf l_defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (setf l_set (jm_keySet_0 (jm_get_0 (InputRobotFactory.jm_getInstance_0))))
        (setf l_nameArray (jm_toArray_0 l_set))
        (setf l_size (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_addElement_1 l_defaultComboBoxModel (aref l_nameArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_defaultComboBoxModel))))


(JR.classPackage "InputAutomationTypeDefaultComboBoxModelFactory" "org.allbinary.input.automation.actions.script.condition.processors.input")

