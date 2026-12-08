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
;;;; package org.allbinary.game.paint

(defclass PressStartMenuPaintable (Paintable)
  ((f_displayInfo :initform nil)
   (f_PRESS_START :initform nil)
   (f_KEY_START :initform nil)
   (f_MENU_START :initform nil)
   (f_myFontProcessor :initform nil)
   (f_startString :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_flash :initform nil)
   (f_anchor :initform 0)
   (f_beginWidth :initform 0)
   (f_line :initform 0)))

(JR.registerInterfaces (quote PressStartMenuPaintable) (quote (UpdateMyFontInterface )))

    
(defun PressStartMenuPaintable.jnew_0 ()
  (let ((this (make-instance 'PressStartMenuPaintable)))
    (PressStartMenuPaintable.jinit_0 this)
    this))

(defun PressStartMenuPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_PRESS_START) "Press Screen To Start")
    (setf (slot-value this 'f_KEY_START) "Press or Click F2 To Begin")
    (setf (slot-value this 'f_MENU_START) "Press Start From The Menu To Begin")
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_startString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 1100))
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    
  (let ()
    (cl-block jreturn
        (if (jm_isTouch_0 (TouchScreenFactory.jm_getInstance_0))
            (progn
            (setf (JR.lexicalField this 'f_startString) (JR.lexicalField this 'f_PRESS_START)))
            (if (AppletUtil.jm_isAppletLoader_1 this)
            (progn
            (setf (JR.lexicalField this 'f_startString) (JR.lexicalField this 'f_KEY_START)))
            (progn
            (setf (JR.lexicalField this 'f_startString) (JR.lexicalField this 'f_MENU_START)))))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this PressStartMenuPaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_beginWidth) (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) (JR.lexicalField this 'f_startString)) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_line) (JR.i32 (+ (JR.i32 (* 4 (MyFontProcessor.jm_defaultCharWidth_1 l_font))) (ash (jm_getHeight_0 l_font) (- (logand 1 31))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PressStartMenuPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
            (progn
            (if (jm_isFlash_0 this)
                (progn
                (jm_setFlash_1 this nil))
                (progn
                (jm_setFlash_1 this t)))))
        (if (jm_isFlash_0 this)
            (progn
            (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
            (jm_drawString_4 l_graphics (JR.lexicalField this 'f_startString) (JR.i32 (- (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_beginWidth))) (JR.i32 (- (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_line))) (JR.lexicalField this 'f_anchor))))))))

    
(unless (fboundp 'jm_setFlash_1) (cl-defgeneric jm_setFlash_1 (this p1)))
(cl-defmethod jm_setFlash_1 ((this PressStartMenuPaintable) l_flash)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_flash) l_flash))))

    
(unless (fboundp 'jm_isFlash_0) (cl-defgeneric jm_isFlash_0 (this)))
(cl-defmethod jm_isFlash_0 ((this PressStartMenuPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_flash)))))
(JR.inheritStatics "PressStartMenuPaintable" "Paintable")
(JR.inheritStatics "PressStartMenuPaintable" "UpdateMyFontInterface")


(JR.classPackage "PressStartMenuPaintable" "org.allbinary.game.paint")

