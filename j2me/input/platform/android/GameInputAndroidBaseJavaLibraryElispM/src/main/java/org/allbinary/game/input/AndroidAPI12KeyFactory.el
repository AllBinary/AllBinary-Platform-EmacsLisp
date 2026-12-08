;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass AndroidAPI12KeyFactory (AndroidAPI9KeyFactory)
  ())

(defvar AndroidAPI12KeyFactory.jcell_instance12 :jnone)
(defun AndroidAPI12KeyFactory.jstatic_instance12 ()
  (when (eq AndroidAPI12KeyFactory.jcell_instance12 :jnone) (setq AndroidAPI12KeyFactory.jcell_instance12 nil) (setq AndroidAPI12KeyFactory.jcell_instance12 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  AndroidAPI12KeyFactory.jcell_instance12)
(defun AndroidAPI12KeyFactory.jset_instance12 (value) (setq AndroidAPI12KeyFactory.jcell_instance12 value))
(gv-define-simple-setter AndroidAPI12KeyFactory.jstatic_instance12 AndroidAPI12KeyFactory.jset_instance12)

    
(defun AndroidAPI12KeyFactory.jm_getAPI12Instance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (AndroidAPI12KeyFactory.jstatic_instance12) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (AndroidAPI12KeyFactory.jstatic_instance12) (AndroidAPI12KeyFactory.jnew_0))))
        (cl-return-from jreturn (AndroidAPI12KeyFactory.jstatic_instance12)))))

    
(defun AndroidAPI12KeyFactory.jnew_0 ()
  (let ((this (make-instance 'AndroidAPI12KeyFactory)))
    (AndroidAPI12KeyFactory.jinit_0 this)
    this))

(defun AndroidAPI12KeyFactory.jinit_0 (this)
  (JR.superInit "AndroidAPI9KeyFactory" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_1) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_1) "BUTTON 1"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_10) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_10) "BUTTON 10"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_11) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_11) "BUTTON 11"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_12) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_12) "BUTTON 12"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_13) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_13) "BUTTON 13"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_14) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_14) "BUTTON 14"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_15) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_15) "BUTTON 15"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_16) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_16) "BUTTON 16"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_2) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_2) "BUTTON 2"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_3) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_3) "BUTTON 3"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_4) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_4) "BUTTON 4"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_5) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_5) "BUTTON 5"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_6) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_6) "BUTTON 6"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_7) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_7) "BUTTON 7"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_8) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_8) "BUTTON 8"))
        (setf (JR.lexicalField this 'f_KEYCODE_BUTTON_9) (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_9) "BUTTON 9"))))
  this)
(JR.inheritStatics "AndroidAPI12KeyFactory" "AndroidAPI9KeyFactory")


(JR.classPackage "AndroidAPI12KeyFactory" "org.allbinary.game.input")

