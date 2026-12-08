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

(defclass PreGameSelectorPaintable (InitUpdatePaintable)
  ((f_title :initform nil)
   (f_canvasDrawLineString :initform nil)
   (f_preGameScrollSelectionForm :initform nil)))

    
(defun PreGameSelectorPaintable.jnew_2 (l_title l_preGameScrollSelectionForm)
  (let ((this (make-instance 'PreGameSelectorPaintable)))
    (PreGameSelectorPaintable.jinit_2 this l_title l_preGameScrollSelectionForm)
    this))

(defun PreGameSelectorPaintable.jinit_2 (this l_title l_preGameScrollSelectionForm)
  (JR.superInit "InitUpdatePaintable" 0 this)
    
    
    
  (let (l_displayInfo)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) l_title)
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_canvasDrawLineString) (CanvasDrawLineString.jnew_2 (jm_getLastHalfWidth_0 l_displayInfo) 0))
        (setf (JR.lexicalField this 'f_preGameScrollSelectionForm) l_preGameScrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this PreGameSelectorPaintable))
  (let (l_displayInfo)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_canvasDrawLineString) (CanvasDrawLineString.jnew_2 (jm_getLastHalfWidth_0 l_displayInfo) 0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PreGameSelectorPaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (jm_paint_3 (JR.lexicalField this 'f_canvasDrawLineString) l_graphics (JR.lexicalField this 'f_title) 0)
        (jm_paint_1 (jm_getPreGameSelectionForm_0 this) l_graphics))))

    
(unless (fboundp 'jm_getPreGameSelectionForm_0) (cl-defgeneric jm_getPreGameSelectionForm_0 (this)))
(cl-defmethod jm_getPreGameSelectionForm_0 ((this PreGameSelectorPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_preGameScrollSelectionForm)))))
(JR.inheritStatics "PreGameSelectorPaintable" "InitUpdatePaintable")


(JR.classPackage "PreGameSelectorPaintable" "org.allbinary.game.displayable.canvas")

