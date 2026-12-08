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
;;;; package org.allbinary.game.input

(defclass J2MEKeyFactory (JObject)
  ((f_gameKeyFactory :initform nil)))

(defvar J2MEKeyFactory.jcell_instance :jnone)
(defun J2MEKeyFactory.jstatic_instance ()
  (when (eq J2MEKeyFactory.jcell_instance :jnone) (setq J2MEKeyFactory.jcell_instance nil) (setq J2MEKeyFactory.jcell_instance (J2MEKeyFactory.jnew_0)))
  J2MEKeyFactory.jcell_instance)
(defun J2MEKeyFactory.jset_instance (value) (setq J2MEKeyFactory.jcell_instance value))
(gv-define-simple-setter J2MEKeyFactory.jstatic_instance J2MEKeyFactory.jset_instance)

    
(defun J2MEKeyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (J2MEKeyFactory.jstatic_instance)))))

    
(defun J2MEKeyFactory.jnew_0 ()
  (let ((this (make-instance 'J2MEKeyFactory)))
    (J2MEKeyFactory.jinit_0 this)
    this))

(defun J2MEKeyFactory.jinit_0 (this)
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this J2MEKeyFactory))
  (let (l_gameKeyArray l_inputFactory l_index)
    (cl-block jreturn
        (setf l_gameKeyArray (vector (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_DOWN) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_FIRE) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_GAME_A) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_GAME_B) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_GAME_C) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_GAME_D) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM0) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM1) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM2) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM3) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM4) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM5) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM6) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM7) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM8) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM9) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_POUND) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_STAR) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEFT) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEVEL_DOWN) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEVEL_UP) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_RIGHT) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_UP)))
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (progn
            (setf l_index (length l_gameKeyArray))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_add_2 l_inputFactory (jm_getId_0 (aref l_gameKeyArray l_index)) (aref l_gameKeyArray l_index)))))))))

    
(unless (fboundp 'jm_isSubmission_1) (cl-defgeneric jm_isSubmission_1 (this p1)))
(cl-defmethod jm_isSubmission_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_FIRE))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isDelete_1) (cl-defgeneric jm_isDelete_1 (this p1)))
(cl-defmethod jm_isDelete_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_GAME_D))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isBackSpace_1) (cl-defgeneric jm_isBackSpace_1 (this p1)))
(cl-defmethod jm_isBackSpace_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isUp_1) (cl-defgeneric jm_isUp_1 (this p1)))
(cl-defmethod jm_isUp_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_UP))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isDown_1) (cl-defgeneric jm_isDown_1 (this p1)))
(cl-defmethod jm_isDown_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_DOWN))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isLeft_1) (cl-defgeneric jm_isLeft_1 (this p1)))
(cl-defmethod jm_isLeft_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEFT))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isRight_1) (cl-defgeneric jm_isRight_1 (this p1)))
(cl-defmethod jm_isRight_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_RIGHT))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isEnter_1) (cl-defgeneric jm_isEnter_1 (this p1)))
(cl-defmethod jm_isEnter_1 ((this J2MEKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_FIRE))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))


(JR.classPackage "J2MEKeyFactory" "org.allbinary.game.input")

