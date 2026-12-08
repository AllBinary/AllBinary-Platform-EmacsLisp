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
;;;; package org.allbinary.input.motion.button

(defclass CurrentlyPressedTouchButtonSingleton (JObject)
  ((f_list :initform nil)))

(defvar CurrentlyPressedTouchButtonSingleton.jcell_instance :jnone)
(defun CurrentlyPressedTouchButtonSingleton.jstatic_instance ()
  (when (eq CurrentlyPressedTouchButtonSingleton.jcell_instance :jnone) (setq CurrentlyPressedTouchButtonSingleton.jcell_instance nil) (setq CurrentlyPressedTouchButtonSingleton.jcell_instance (CurrentlyPressedTouchButtonSingleton.jnew_0)))
  CurrentlyPressedTouchButtonSingleton.jcell_instance)
(defun CurrentlyPressedTouchButtonSingleton.jset_instance (value) (setq CurrentlyPressedTouchButtonSingleton.jcell_instance value))
(gv-define-simple-setter CurrentlyPressedTouchButtonSingleton.jstatic_instance CurrentlyPressedTouchButtonSingleton.jset_instance)

    
(defun CurrentlyPressedTouchButtonSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CurrentlyPressedTouchButtonSingleton.jstatic_instance)))))

    
(defun CurrentlyPressedTouchButtonSingleton.jnew_0 ()
  (let ((this (make-instance 'CurrentlyPressedTouchButtonSingleton)))
    (CurrentlyPressedTouchButtonSingleton.jinit_0 this)
    this))

(defun CurrentlyPressedTouchButtonSingleton.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this CurrentlyPressedTouchButtonSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_removeAt_1) (cl-defgeneric jm_removeAt_1 (this p1)))
(cl-defmethod jm_removeAt_1 ((this CurrentlyPressedTouchButtonSingleton) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_removeAt_1 (JR.lexicalField this 'f_list) l_index)))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this CurrentlyPressedTouchButtonSingleton) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_remove_1 (JR.lexicalField this 'f_list) l_touchButtonInput)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this CurrentlyPressedTouchButtonSingleton) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_contains_1) (cl-defgeneric jm_contains_1 (this p1)))
(cl-defmethod jm_contains_1 ((this CurrentlyPressedTouchButtonSingleton) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_list) l_touchButtonInput)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this CurrentlyPressedTouchButtonSingleton) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_touchButtonInput))))


(JR.classPackage "CurrentlyPressedTouchButtonSingleton" "org.allbinary.input.motion.button")

