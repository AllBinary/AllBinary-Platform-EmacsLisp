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

(defclass BasicTouchInputFactory (JObject)
  ((f_logUtil :initform nil)
   (f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY :initform nil)
   (f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY :initform nil)
   (f_SPECIAL_BUTTON_SIX :initform nil)
   (f_SPECIAL_BUTTON_FIVE :initform nil)
   (f_SPECIAL_BUTTON_FOUR :initform nil)
   (f_SPECIAL_BUTTON_THREE :initform nil)
   (f_SPECIAL_BUTTON_TWO :initform nil)
   (f_SPECIAL_BUTTON_ONE :initform nil)
   (f_UP :initform nil)
   (f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_DOWN :initform nil)
   (f_NONE :initform nil)
   (f_initialized :initform nil)
   (f_list :initform nil)))

(defvar BasicTouchInputFactory.jcell_instance :jnone)
(defun BasicTouchInputFactory.jstatic_instance ()
  (when (eq BasicTouchInputFactory.jcell_instance :jnone) (setq BasicTouchInputFactory.jcell_instance nil) (setq BasicTouchInputFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  BasicTouchInputFactory.jcell_instance)
(defun BasicTouchInputFactory.jset_instance (value) (setq BasicTouchInputFactory.jcell_instance value))
(gv-define-simple-setter BasicTouchInputFactory.jstatic_instance BasicTouchInputFactory.jset_instance)

    
(defun BasicTouchInputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (BasicTouchInputFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (BasicTouchInputFactory.jstatic_instance) (BasicTouchInputFactory.jnew_0))))
        (cl-return-from jreturn (BasicTouchInputFactory.jstatic_instance)))))

    
(defun BasicTouchInputFactory.jnew_0 ()
  (let ((this (make-instance 'BasicTouchInputFactory)))
    (BasicTouchInputFactory.jinit_0 this)
    this))

(defun BasicTouchInputFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_initialized) nil)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let (l_MAX)
    (cl-block jreturn
        (setf l_MAX (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 41)) "Button 7 - Testing Only May Cross Over Key Values"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 42)) "Button 8 - Testing Only May Cross Over Key Values"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_SIX) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 30)) "Button 6"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_FIVE) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 31)) "Button 5"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_FOUR) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 32)) "Button 4"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_THREE) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 33)) "Button 3"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_TWO) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 34)) "Button 2"))
        (setf (JR.lexicalField this 'f_SPECIAL_BUTTON_ONE) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 35)) "Button 1"))
        (setf (JR.lexicalField this 'f_UP) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 36)) "Up Button"))
        (setf (JR.lexicalField this 'f_LEFT) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 37)) "Left Button"))
        (setf (JR.lexicalField this 'f_RIGHT) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 38)) "Right Button"))
        (setf (JR.lexicalField this 'f_DOWN) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 39)) "Down Button"))
        (setf (JR.lexicalField this 'f_NONE) (TouchButtonInput.jnew_2 (JR.i32 (- l_MAX 40)) "No Button"))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BasicTouchInputFactory) l_inputToGameKeyMapping)
  (let ()
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_initialized))
            (progn
            (setf (JR.lexicalField this 'f_initialized) t)
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_UP))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_LEFT))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_RIGHT))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_DOWN))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_TWO))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_FOUR))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_THREE))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_ONE))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_FIVE))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_SIX))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_SIX))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY))
            (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY))
            (jm_updateAllFromList_2 this (JR.lexicalField this 'f_list) l_inputToGameKeyMapping))))))

    
(unless (fboundp 'jm_updateAll_1) (cl-defgeneric jm_updateAll_1 (this p1)))
(cl-defmethod jm_updateAll_1 ((this BasicTouchInputFactory) l_inputToGameKeyMapping)
  (let ()
    (cl-block jreturn
        (jm_updateAllFromList_2 this (JR.lexicalField this 'f_list) l_inputToGameKeyMapping))))

    
(unless (fboundp 'jm_updateAllFromList_2) (cl-defgeneric jm_updateAllFromList_2 (this p1 p2)))
(cl-defmethod jm_updateAllFromList_2 ((this BasicTouchInputFactory) l_list l_inputToGameKeyMapping)
  (let (l_touchButtonInput l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_size_0 l_list))) this "updateAll")
        (setf l_touchButtonInput nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_touchButtonInput (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_update_1 l_touchButtonInput l_inputToGameKeyMapping))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BasicTouchInputFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "BasicTouchInputFactory" "org.allbinary.input.motion.button")

