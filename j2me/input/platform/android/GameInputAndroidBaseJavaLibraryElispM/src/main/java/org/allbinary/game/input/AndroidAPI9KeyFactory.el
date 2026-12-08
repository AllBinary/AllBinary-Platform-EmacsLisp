;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass AndroidAPI9KeyFactory (AndroidKeyFactory)
  ())

(defvar AndroidAPI9KeyFactory.jcell_instance :jnone)
(defun AndroidAPI9KeyFactory.jstatic_instance ()
  (when (eq AndroidAPI9KeyFactory.jcell_instance :jnone) (setq AndroidAPI9KeyFactory.jcell_instance nil) (setq AndroidAPI9KeyFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  AndroidAPI9KeyFactory.jcell_instance)
(defun AndroidAPI9KeyFactory.jset_instance (value) (setq AndroidAPI9KeyFactory.jcell_instance value))
(gv-define-simple-setter AndroidAPI9KeyFactory.jstatic_instance AndroidAPI9KeyFactory.jset_instance)

    
(defun AndroidAPI9KeyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (AndroidAPI9KeyFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (AndroidAPI9KeyFactory.jstatic_instance) (AndroidAPI9KeyFactory.jnew_0))))
        (cl-return-from jreturn (AndroidAPI9KeyFactory.jstatic_instance)))))

    
(defun AndroidAPI9KeyFactory.jnew_0 ()
  (let ((this (make-instance 'AndroidAPI9KeyFactory)))
    (AndroidAPI9KeyFactory.jinit_0 this)
    this))

(defun AndroidAPI9KeyFactory.jinit_0 (this)
  (JR.superInit "AndroidKeyFactory" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_L1) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_L1) "BUTTON L1"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_R1) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_R1) "BUTTON R1"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_THUMBR) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_THUMBR) "BUTTON THUMBR"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_THUMBL) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_THUMBL) "BUTTON THUMBL"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_START) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_START) "BUTTON START"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_MODE) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_MODE) "BUTTON MODE"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_B) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_B) "BUTTON B"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_A) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_A) "BUTTON A"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_X) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_X) "BUTTON X"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_Y) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_Y) "BUTTON Y"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_L2) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_L2) "BUTTON L2"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_R2) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_R2) "BUTTON R2"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_SELECT) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_SELECT) "BUTTON SELECT"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_C) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_C) "BUTTON C"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_Z) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_Z) "BUTTON Z"))))
  this)
(JR.inheritStatics "AndroidAPI9KeyFactory" "AndroidKeyFactory")


(JR.classPackage "AndroidAPI9KeyFactory" "org.allbinary.game.input")

