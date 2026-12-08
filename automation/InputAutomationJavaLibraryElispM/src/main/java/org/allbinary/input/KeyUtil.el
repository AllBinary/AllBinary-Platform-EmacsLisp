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
;;;; package org.allbinary.input

(defclass KeyUtil (JObject)
  ())

    
(defun KeyUtil.jnew_0 ()
  (let ((this (make-instance 'KeyUtil)))
    (KeyUtil.jinit_0 this)
    this))

(defun KeyUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeyUtil.jm_isNormallyDisplayed_1 (l_keyCode)
  (let ()
    (cl-block jreturn
        (let ((jswitch l_keyCode))
            (cond
                ((or (equal jswitch (KeyEvent.jstatic_VK_SPACE)) (equal jswitch (KeyEvent.jstatic_VK_COMMA)) (equal jswitch (KeyEvent.jstatic_VK_MINUS)) (equal jswitch (KeyEvent.jstatic_VK_PERIOD)) (equal jswitch (KeyEvent.jstatic_VK_SLASH)) (equal jswitch (KeyEvent.jstatic_VK_0)) (equal jswitch (KeyEvent.jstatic_VK_1)) (equal jswitch (KeyEvent.jstatic_VK_2)) (equal jswitch (KeyEvent.jstatic_VK_3)) (equal jswitch (KeyEvent.jstatic_VK_4)) (equal jswitch (KeyEvent.jstatic_VK_5)) (equal jswitch (KeyEvent.jstatic_VK_6)) (equal jswitch (KeyEvent.jstatic_VK_7)) (equal jswitch (KeyEvent.jstatic_VK_8)) (equal jswitch (KeyEvent.jstatic_VK_9)) (equal jswitch (KeyEvent.jstatic_VK_SEMICOLON)) (equal jswitch (KeyEvent.jstatic_VK_EQUALS)) (equal jswitch (KeyEvent.jstatic_VK_A)) (equal jswitch (KeyEvent.jstatic_VK_B)) (equal jswitch (KeyEvent.jstatic_VK_C)) (equal jswitch (KeyEvent.jstatic_VK_D)) (equal jswitch (KeyEvent.jstatic_VK_E)) (equal jswitch (KeyEvent.jstatic_VK_F)) (equal jswitch (KeyEvent.jstatic_VK_G)) (equal jswitch (KeyEvent.jstatic_VK_H)) (equal jswitch (KeyEvent.jstatic_VK_I)) (equal jswitch (KeyEvent.jstatic_VK_J)) (equal jswitch (KeyEvent.jstatic_VK_K)) (equal jswitch (KeyEvent.jstatic_VK_L)) (equal jswitch (KeyEvent.jstatic_VK_M)) (equal jswitch (KeyEvent.jstatic_VK_N)) (equal jswitch (KeyEvent.jstatic_VK_O)) (equal jswitch (KeyEvent.jstatic_VK_P)) (equal jswitch (KeyEvent.jstatic_VK_Q)) (equal jswitch (KeyEvent.jstatic_VK_R)) (equal jswitch (KeyEvent.jstatic_VK_S)) (equal jswitch (KeyEvent.jstatic_VK_T)) (equal jswitch (KeyEvent.jstatic_VK_U)) (equal jswitch (KeyEvent.jstatic_VK_V)) (equal jswitch (KeyEvent.jstatic_VK_W)) (equal jswitch (KeyEvent.jstatic_VK_X)) (equal jswitch (KeyEvent.jstatic_VK_Y)) (equal jswitch (KeyEvent.jstatic_VK_Z)) (equal jswitch (KeyEvent.jstatic_VK_OPEN_BRACKET)) (equal jswitch (KeyEvent.jstatic_VK_BACK_SLASH)) (equal jswitch (KeyEvent.jstatic_VK_CLOSE_BRACKET)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD0)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD1)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD2)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD3)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD4)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD5)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD6)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD7)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD8)) (equal jswitch (KeyEvent.jstatic_VK_NUMPAD9)) (equal jswitch (KeyEvent.jstatic_VK_MULTIPLY)) (equal jswitch (KeyEvent.jstatic_VK_ADD)) (equal jswitch (KeyEvent.jstatic_VK_SEPARATER)) (equal jswitch (KeyEvent.jstatic_VK_SUBTRACT)) (equal jswitch (KeyEvent.jstatic_VK_DECIMAL)) (equal jswitch (KeyEvent.jstatic_VK_DIVIDE)))
                (cl-return-from jreturn t))
                (t
                (cl-return-from jreturn nil)))))))


(JR.classPackage "KeyUtil" "org.allbinary.input")

