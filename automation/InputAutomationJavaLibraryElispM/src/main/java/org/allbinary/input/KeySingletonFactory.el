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

(defclass KeySingletonFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar KeySingletonFactory.jclinit_state nil)
(defun KeySingletonFactory.jclinit ()
  (unless KeySingletonFactory.jclinit_state
    (setf KeySingletonFactory.jclinit_state t)
    (KeySingletonFactory.jinitializer))
  nil)

(defvar KeySingletonFactory.jcell_keyStringHashtable :jnone)
(defun KeySingletonFactory.jstatic_keyStringHashtable ()
  (KeySingletonFactory.jclinit)
  (when (eq KeySingletonFactory.jcell_keyStringHashtable :jnone) (setq KeySingletonFactory.jcell_keyStringHashtable nil) (setq KeySingletonFactory.jcell_keyStringHashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  KeySingletonFactory.jcell_keyStringHashtable)
(defun KeySingletonFactory.jset_keyStringHashtable (value)
  (KeySingletonFactory.jclinit) (setq KeySingletonFactory.jcell_keyStringHashtable value))
(gv-define-simple-setter KeySingletonFactory.jstatic_keyStringHashtable KeySingletonFactory.jset_keyStringHashtable)

(defvar KeySingletonFactory.jcell_keyArray :jnone)
(defun KeySingletonFactory.jstatic_keyArray ()
  (KeySingletonFactory.jclinit)
  (when (eq KeySingletonFactory.jcell_keyArray :jnone) (setq KeySingletonFactory.jcell_keyArray nil) (setq KeySingletonFactory.jcell_keyArray (vector (KeyEvent.jstatic_VK_0) (KeyEvent.jstatic_VK_1) (KeyEvent.jstatic_VK_2) (KeyEvent.jstatic_VK_3) (KeyEvent.jstatic_VK_4) (KeyEvent.jstatic_VK_5) (KeyEvent.jstatic_VK_6) (KeyEvent.jstatic_VK_7) (KeyEvent.jstatic_VK_8) (KeyEvent.jstatic_VK_9) (KeyEvent.jstatic_VK_A) (KeyEvent.jstatic_VK_B) (KeyEvent.jstatic_VK_C) (KeyEvent.jstatic_VK_D) (KeyEvent.jstatic_VK_E) (KeyEvent.jstatic_VK_F) (KeyEvent.jstatic_VK_G) (KeyEvent.jstatic_VK_H) (KeyEvent.jstatic_VK_I) (KeyEvent.jstatic_VK_J) (KeyEvent.jstatic_VK_K) (KeyEvent.jstatic_VK_L) (KeyEvent.jstatic_VK_M) (KeyEvent.jstatic_VK_N) (KeyEvent.jstatic_VK_O) (KeyEvent.jstatic_VK_Q) (KeyEvent.jstatic_VK_R) (KeyEvent.jstatic_VK_S) (KeyEvent.jstatic_VK_T) (KeyEvent.jstatic_VK_U) (KeyEvent.jstatic_VK_V) (KeyEvent.jstatic_VK_W) (KeyEvent.jstatic_VK_X) (KeyEvent.jstatic_VK_Y) (KeyEvent.jstatic_VK_Z) (KeyEvent.jstatic_VK_NUMPAD0) (KeyEvent.jstatic_VK_NUMPAD1) (KeyEvent.jstatic_VK_NUMPAD2) (KeyEvent.jstatic_VK_NUMPAD3) (KeyEvent.jstatic_VK_NUMPAD4) (KeyEvent.jstatic_VK_NUMPAD5) (KeyEvent.jstatic_VK_NUMPAD6) (KeyEvent.jstatic_VK_NUMPAD7) (KeyEvent.jstatic_VK_NUMPAD8) (KeyEvent.jstatic_VK_NUMPAD9) (KeyEvent.jstatic_VK_NUM_LOCK) (KeyEvent.jstatic_VK_F1) (KeyEvent.jstatic_VK_F2) (KeyEvent.jstatic_VK_F3) (KeyEvent.jstatic_VK_F4) (KeyEvent.jstatic_VK_F5) (KeyEvent.jstatic_VK_F6) (KeyEvent.jstatic_VK_F7) (KeyEvent.jstatic_VK_F8) (KeyEvent.jstatic_VK_F9) (KeyEvent.jstatic_VK_F10) (KeyEvent.jstatic_VK_F11) (KeyEvent.jstatic_VK_F12) (KeyEvent.jstatic_VK_F13) (KeyEvent.jstatic_VK_F14) (KeyEvent.jstatic_VK_F15) (KeyEvent.jstatic_VK_F16) (KeyEvent.jstatic_VK_F17) (KeyEvent.jstatic_VK_F18) (KeyEvent.jstatic_VK_F19) (KeyEvent.jstatic_VK_F20) (KeyEvent.jstatic_VK_F21) (KeyEvent.jstatic_VK_F22) (KeyEvent.jstatic_VK_F23) (KeyEvent.jstatic_VK_F24) (KeyEvent.jstatic_VK_ACCEPT) (KeyEvent.jstatic_VK_ADD) (KeyEvent.jstatic_VK_AGAIN) (KeyEvent.jstatic_VK_ALL_CANDIDATES) (KeyEvent.jstatic_VK_ALPHANUMERIC) (KeyEvent.jstatic_VK_ALT) (KeyEvent.jstatic_VK_ALT_GRAPH) (KeyEvent.jstatic_VK_AMPERSAND) (KeyEvent.jstatic_VK_ASTERISK) (KeyEvent.jstatic_VK_AT) (KeyEvent.jstatic_VK_BACK_QUOTE) (KeyEvent.jstatic_VK_BACK_SLASH) (KeyEvent.jstatic_VK_BACK_SPACE) (KeyEvent.jstatic_VK_BEGIN) (KeyEvent.jstatic_VK_BRACELEFT) (KeyEvent.jstatic_VK_BRACERIGHT) (KeyEvent.jstatic_VK_CANCEL) (KeyEvent.jstatic_VK_CAPS_LOCK) (KeyEvent.jstatic_VK_CIRCUMFLEX) (KeyEvent.jstatic_VK_CLEAR) (KeyEvent.jstatic_VK_CLOSE_BRACKET) (KeyEvent.jstatic_VK_CODE_INPUT) (KeyEvent.jstatic_VK_COLON) (KeyEvent.jstatic_VK_COMMA) (KeyEvent.jstatic_VK_COMPOSE) (KeyEvent.jstatic_VK_CONTEXT_MENU) (KeyEvent.jstatic_VK_CONTROL) (KeyEvent.jstatic_VK_CONVERT) (KeyEvent.jstatic_VK_COPY) (KeyEvent.jstatic_VK_CUT) (KeyEvent.jstatic_VK_DEAD_ABOVEDOT) (KeyEvent.jstatic_VK_DEAD_ABOVERING) (KeyEvent.jstatic_VK_DEAD_ACUTE) (KeyEvent.jstatic_VK_DEAD_BREVE) (KeyEvent.jstatic_VK_DEAD_CARON) (KeyEvent.jstatic_VK_DEAD_CEDILLA) (KeyEvent.jstatic_VK_DEAD_CIRCUMFLEX) (KeyEvent.jstatic_VK_DEAD_DIAERESIS) (KeyEvent.jstatic_VK_DEAD_DOUBLEACUTE) (KeyEvent.jstatic_VK_DEAD_GRAVE) (KeyEvent.jstatic_VK_DEAD_IOTA) (KeyEvent.jstatic_VK_DEAD_MACRON) (KeyEvent.jstatic_VK_DEAD_OGONEK) (KeyEvent.jstatic_VK_DEAD_SEMIVOICED_SOUND) (KeyEvent.jstatic_VK_DEAD_TILDE) (KeyEvent.jstatic_VK_DEAD_VOICED_SOUND) (KeyEvent.jstatic_VK_DECIMAL) (KeyEvent.jstatic_VK_DELETE) (KeyEvent.jstatic_VK_DIVIDE) (KeyEvent.jstatic_VK_DOLLAR) (KeyEvent.jstatic_VK_DOWN) (KeyEvent.jstatic_VK_END) (KeyEvent.jstatic_VK_ENTER) (KeyEvent.jstatic_VK_EQUALS) (KeyEvent.jstatic_VK_ESCAPE) (KeyEvent.jstatic_VK_EURO_SIGN) (KeyEvent.jstatic_VK_EXCLAMATION_MARK) (KeyEvent.jstatic_VK_FINAL) (KeyEvent.jstatic_VK_FIND) (KeyEvent.jstatic_VK_FULL_WIDTH) (KeyEvent.jstatic_VK_GREATER) (KeyEvent.jstatic_VK_HALF_WIDTH) (KeyEvent.jstatic_VK_HELP) (KeyEvent.jstatic_VK_HIRAGANA) (KeyEvent.jstatic_VK_HOME) (KeyEvent.jstatic_VK_INPUT_METHOD_ON_OFF) (KeyEvent.jstatic_VK_INSERT) (KeyEvent.jstatic_VK_INVERTED_EXCLAMATION_MARK) (KeyEvent.jstatic_VK_JAPANESE_HIRAGANA) (KeyEvent.jstatic_VK_JAPANESE_KATAKANA) (KeyEvent.jstatic_VK_JAPANESE_ROMAN) (KeyEvent.jstatic_VK_KANA) (KeyEvent.jstatic_VK_KANA_LOCK) (KeyEvent.jstatic_VK_KANJI) (KeyEvent.jstatic_VK_KATAKANA) (KeyEvent.jstatic_VK_KP_DOWN) (KeyEvent.jstatic_VK_KP_LEFT) (KeyEvent.jstatic_VK_KP_RIGHT) (KeyEvent.jstatic_VK_KP_UP) (KeyEvent.jstatic_VK_LEFT) (KeyEvent.jstatic_VK_LEFT_PARENTHESIS) (KeyEvent.jstatic_VK_LESS) (KeyEvent.jstatic_VK_META) (KeyEvent.jstatic_VK_MINUS) (KeyEvent.jstatic_VK_MODECHANGE) (KeyEvent.jstatic_VK_MULTIPLY) (KeyEvent.jstatic_VK_NONCONVERT) (KeyEvent.jstatic_VK_NUMBER_SIGN) (KeyEvent.jstatic_VK_OPEN_BRACKET) (KeyEvent.jstatic_VK_PAGE_DOWN) (KeyEvent.jstatic_VK_PAGE_UP) (KeyEvent.jstatic_VK_PASTE) (KeyEvent.jstatic_VK_PAUSE) (KeyEvent.jstatic_VK_PERIOD) (KeyEvent.jstatic_VK_PLUS) (KeyEvent.jstatic_VK_PREVIOUS_CANDIDATE) (KeyEvent.jstatic_VK_PRINTSCREEN) (KeyEvent.jstatic_VK_PROPS) (KeyEvent.jstatic_VK_QUOTE) (KeyEvent.jstatic_VK_QUOTEDBL) (KeyEvent.jstatic_VK_RIGHT) (KeyEvent.jstatic_VK_RIGHT_PARENTHESIS) (KeyEvent.jstatic_VK_SCROLL_LOCK) (KeyEvent.jstatic_VK_SEMICOLON) (KeyEvent.jstatic_VK_SEPARATER) (KeyEvent.jstatic_VK_SEPARATOR) (KeyEvent.jstatic_VK_SHIFT) (KeyEvent.jstatic_VK_SLASH) (KeyEvent.jstatic_VK_SPACE) (KeyEvent.jstatic_VK_STOP) (KeyEvent.jstatic_VK_SUBTRACT) (KeyEvent.jstatic_VK_TAB) (KeyEvent.jstatic_VK_UNDEFINED) (KeyEvent.jstatic_VK_UNDERSCORE) (KeyEvent.jstatic_VK_UNDO) (KeyEvent.jstatic_VK_UP) (KeyEvent.jstatic_VK_WINDOWS))))
  KeySingletonFactory.jcell_keyArray)
(defun KeySingletonFactory.jset_keyArray (value)
  (KeySingletonFactory.jclinit) (setq KeySingletonFactory.jcell_keyArray value))
(gv-define-simple-setter KeySingletonFactory.jstatic_keyArray KeySingletonFactory.jset_keyArray)

    
(defun KeySingletonFactory.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_keyAsString l_index)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (condition-case jcaught (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (KeySingletonFactory.jstatic_keyArray)))
                    (cl-block jcontinue
                (setf l_keyAsString (KeyEvent.jm_getKeyText_1 (aref (KeySingletonFactory.jstatic_keyArray) l_index)))
                (jm_put_2 (KeySingletonFactory.jstatic_keyStringHashtable) l_keyAsString (aref (KeySingletonFactory.jstatic_keyArray) l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "KeySingleFactory" l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun KeySingletonFactory.jnew_0 ()
  (KeySingletonFactory.jclinit)
  (let ((this (make-instance 'KeySingletonFactory)))
    (KeySingletonFactory.jinit_0 this)
    this))

(defun KeySingletonFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeySingletonFactory.jm_getHashtable_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (KeySingletonFactory.jstatic_keyStringHashtable)))))

    
(defun KeySingletonFactory.jm_getInstance_1 (l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.str l_index)))))

    
(defun KeySingletonFactory.jm_getArray_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (KeySingletonFactory.jstatic_keyArray)))))


(JR.classPackage "KeySingletonFactory" "org.allbinary.input")

