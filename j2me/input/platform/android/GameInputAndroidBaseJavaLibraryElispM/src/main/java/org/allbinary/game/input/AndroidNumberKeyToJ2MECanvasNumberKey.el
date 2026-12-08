;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass AndroidNumberKeyToJ2MECanvasNumberKey (JObject)
  ())

(defvar AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap :jnone)
(defun AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap ()
  (when (eq AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap :jnone) (setq AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap nil) (setq AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap (JR.tagArray "I" (JR.newArray 0 17))))
  AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap)
(defun AndroidNumberKeyToJ2MECanvasNumberKey.jset_androidtoJavaMicroEditionKeyMap (value) (setq AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap value))
(gv-define-simple-setter AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap AndroidNumberKeyToJ2MECanvasNumberKey.jset_androidtoJavaMicroEditionKeyMap)

    
(defun AndroidNumberKeyToJ2MECanvasNumberKey.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_0)) (Canvas.jstatic_KEY_NUM0))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_1)) (Canvas.jstatic_KEY_NUM1))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_2)) (Canvas.jstatic_KEY_NUM2))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_3)) (Canvas.jstatic_KEY_NUM3))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_4)) (Canvas.jstatic_KEY_NUM4))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_5)) (Canvas.jstatic_KEY_NUM5))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_6)) (Canvas.jstatic_KEY_NUM6))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_7)) (Canvas.jstatic_KEY_NUM7))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_8)) (Canvas.jstatic_KEY_NUM8))
        (setf (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_9)) (Canvas.jstatic_KEY_NUM9)))))

    
(defun AndroidNumberKeyToJ2MECanvasNumberKey.jnew_0 ()
  (let ((this (make-instance 'AndroidNumberKeyToJ2MECanvasNumberKey)))
    (AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0 this)
    this))

(defun AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AndroidNumberKeyToJ2MECanvasNumberKey.jm_getKey_1 (l_key)
  (let (l_value)
    (cl-block jreturn
        (if (< l_key (length (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap)))
            (progn
            (setf l_value (aref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) l_key))
            (if (/= l_value 0)
                (progn
                (cl-return-from jreturn l_value)))))
        (cl-return-from jreturn l_key))))


(JR.classPackage "AndroidNumberKeyToJ2MECanvasNumberKey" "org.allbinary.game.input")

