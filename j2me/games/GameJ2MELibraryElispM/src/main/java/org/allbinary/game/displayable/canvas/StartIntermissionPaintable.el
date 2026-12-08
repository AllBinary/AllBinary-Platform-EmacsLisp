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
;;;; package org.allbinary.game.displayable.canvas

(defclass StartIntermissionPaintable (InitUpdatePaintable)
  ((f_fontDebugFactory :initform nil)
   (f_basicSetColorUtil :initform nil)
   (f_gameCanvas :initform nil)
   (f_stringArray :initform nil)
   (f_fontSize :initform 0)
   (f_font :initform nil)
   (f_lastWidth :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_basicColor :initform nil)
   (f_color :initform 0)
   (f_lineYOffsetArray :initform nil)
   (f_hasChanged :initform nil)
   (f_anchor :initform 0)
   (f_fontHeightP :initform 0)
   (f_BEGIN_LEVEL :initform nil)
   (f_EMPTY_STRING :initform nil)))

(JR.registerInterfaces (quote StartIntermissionPaintable) (quote (UpdateMyFontInterface )))

    
(defun StartIntermissionPaintable.jnew_4 (l_gameCanvas l_stringArray l_basicColor l_font)
  (let ((this (make-instance 'StartIntermissionPaintable)))
    (StartIntermissionPaintable.jinit_4 this l_gameCanvas l_stringArray l_basicColor l_font)
    this))

(defun StartIntermissionPaintable.jinit_4 (this l_gameCanvas l_stringArray l_basicColor l_font)
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_fontDebugFactory) (FontDebugFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
    (setf (slot-value this 'f_lineYOffsetArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    (setf (slot-value this 'f_hasChanged) t)
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    (setf (slot-value this 'f_BEGIN_LEVEL) "Begin Level ")
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)
        (setf (JR.lexicalField this 'f_stringArray) l_stringArray)
        (setf (JR.lexicalField this 'f_lastWidth) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_stringArray)))))
        (jm_setBasicColorP_1 this l_basicColor)
        (setf (JR.lexicalField this 'f_color) (jm_intValue_0 l_basicColor))
        (setf (JR.lexicalField this 'f_fontSize) (jm_getSize_0 l_font))
        (setf (JR.lexicalField this 'f_font) l_font)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this StartIntermissionPaintable) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeightP) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this StartIntermissionPaintable) l_graphics)
  (let (l_existingFont l_displayInfo l_beginWidth l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_existingFont (jm_getFont_0 l_graphics))
        (jm_setFont_2 (JR.lexicalField this 'f_fontDebugFactory) (JR.lexicalField this 'f_font) l_graphics)
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_basicColor) (JR.lexicalField this 'f_color))
        (setf l_beginWidth 0)
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_lineYOffsetArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (JR.lexicalField this 'f_hasChanged)
                (progn
                (setf (aref (JR.lexicalField this 'f_lastWidth) l_index) (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) (aref (JR.lexicalField this 'f_stringArray) l_index)) (- (logand 1 31))))))
            (setf l_beginWidth (aref (JR.lexicalField this 'f_lastWidth) l_index))
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_stringArray) l_index) (JR.i32 (- (jm_getLastHalfWidth_0 l_displayInfo) l_beginWidth)) (JR.i32 (- (jm_getLastHalfHeight_0 l_displayInfo) (aref (JR.lexicalField this 'f_lineYOffsetArray) l_index))) (JR.lexicalField this 'f_anchor)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (JR.lexicalField this 'f_hasChanged) nil)
        (jm_setFont_2 (JR.lexicalField this 'f_fontDebugFactory) l_existingFont l_graphics))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this StartIntermissionPaintable))
  (let (l_level l_index)
    (cl-block jreturn
        (setf l_level (jm_getCurrentLevel_0 (jm_getGameInfo_0 (jm_getLayerManager_0 (JR.lexicalField this 'f_gameCanvas)))))
        (setf (aref (JR.lexicalField this 'f_stringArray) 0) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_BEGIN_LEVEL)) l_level)))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_stringArray)) 1)))
            (cl-block jbreak (while (>= l_index 1)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_stringArray) l_index) (JR.lexicalField this 'f_EMPTY_STRING)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this StartIntermissionPaintable) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this StartIntermissionPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))
(JR.inheritStatics "StartIntermissionPaintable" "InitUpdatePaintable")
(JR.inheritStatics "StartIntermissionPaintable" "UpdateMyFontInterface")


(JR.classPackage "StartIntermissionPaintable" "org.allbinary.game.displayable.canvas")

