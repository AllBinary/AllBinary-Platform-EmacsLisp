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
;;;; package org.allbinary.game.part

(defclass CountedLayersHudPaintable (JObject)
  ((f_displayInfoSingleton :initform nil)
   (f_partInterfaceArray :initform nil)
   (f_countedTotalStringColor :initform 0)
   (f_countedPartsBorder :initform 0)
   (f_startIndex :initform 0)
   (f_dropSize :initform 0)
   (f_myFontProcessor :initform nil)
   (f_height :initform 0)))

(JR.registerInterfaces (quote CountedLayersHudPaintable) (quote (PaintableInterface UpdateMyFontInterface )))

(defvar CountedLayersHudPaintable.jcell_XXStringWidth :jnone)
(defun CountedLayersHudPaintable.jstatic_XXStringWidth ()
  (when (eq CountedLayersHudPaintable.jcell_XXStringWidth :jnone) (setq CountedLayersHudPaintable.jcell_XXStringWidth 0) (setq CountedLayersHudPaintable.jcell_XXStringWidth 0))
  CountedLayersHudPaintable.jcell_XXStringWidth)
(defun CountedLayersHudPaintable.jset_XXStringWidth (value) (setq CountedLayersHudPaintable.jcell_XXStringWidth value))
(gv-define-simple-setter CountedLayersHudPaintable.jstatic_XXStringWidth CountedLayersHudPaintable.jset_XXStringWidth)

    
(defun CountedLayersHudPaintable.jnew_5 (l_partInterfaceArray l_dropSize l_startIndex l_countedTotalStringColor l_countedPartsBorder)
  (let ((this (make-instance 'CountedLayersHudPaintable)))
    (CountedLayersHudPaintable.jinit_5 this l_partInterfaceArray l_dropSize l_startIndex l_countedTotalStringColor l_countedPartsBorder)
    this))

(defun CountedLayersHudPaintable.jinit_5 (this l_partInterfaceArray l_dropSize l_startIndex l_countedTotalStringColor l_countedPartsBorder)
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_partInterfaceArray) l_partInterfaceArray)
        (setf (JR.lexicalField this 'f_startIndex) l_startIndex)
        (setf (JR.lexicalField this 'f_countedTotalStringColor) l_countedTotalStringColor)
        (setf (JR.lexicalField this 'f_countedPartsBorder) l_countedPartsBorder)
        (setf (JR.lexicalField this 'f_dropSize) l_dropSize)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this CountedLayersHudPaintable) l_graphics)
  (let (l_font l_XXString)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 l_font))
        (if (> (JR.lexicalField this 'f_dropSize) (jm_getHeight_0 l_font))
            (progn
            (setf (JR.lexicalField this 'f_height) (JR.lexicalField this 'f_dropSize))))
        (if (= (CountedLayersHudPaintable.jstatic_XXStringWidth) 0)
            (progn
            (setf l_XXString "XX")
            (setf (CountedLayersHudPaintable.jstatic_XXStringWidth) (jm_stringWidth_1 l_font l_XXString))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CountedLayersHudPaintable) l_graphics)
  (let (l_lastWidth l_widthEdge l_size l_count l_y l_countedLayerInterfaceFactory l_pickedUpLayerInterfaceFactoryInterface l_layerInterface l_charArray l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_lastWidth (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
        (setf l_widthEdge (JR.i32 (- l_lastWidth (JR.lexicalField this 'f_dropSize))))
        (setf l_size (length (JR.lexicalField this 'f_partInterfaceArray)))
        (setf l_count 0)
        (setf l_y 0)
        (setf l_countedLayerInterfaceFactory nil)
        (setf l_pickedUpLayerInterfaceFactoryInterface nil)
        (setf l_layerInterface nil)
        (setf l_charArray nil)
        (progn
            (setf l_index (JR.lexicalField this 'f_startIndex))
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_countedLayerInterfaceFactory (aref (JR.lexicalField this 'f_partInterfaceArray) l_index))
            (if (> (jm_getTotal_0 l_countedLayerInterfaceFactory) 0)
                (progn
                (setf l_pickedUpLayerInterfaceFactoryInterface (jm_getCountedPickedUpLayerInterfaceFactory_0 l_countedLayerInterfaceFactory))
                (setf l_layerInterface (jm_getIconLayer_0 l_pickedUpLayerInterfaceFactoryInterface))
                (setf l_y (JR.i32 (+ 40 (JR.i32 (* l_count (JR.lexicalField this 'f_height))))))
                (jm_setPosition_3 l_layerInterface l_widthEdge l_y (jm_getZP_0 l_layerInterface))
                (jm_paint_1 l_layerInterface l_graphics)
                (jm_setColor_1 l_graphics (JR.lexicalField this 'f_countedTotalStringColor))
                (jm_paint_1 l_countedLayerInterfaceFactory l_graphics)
                (setf l_charArray (jm_getTotalString_0 l_countedLayerInterfaceFactory))
                (jm_drawChars_6 l_graphics l_charArray 0 (length l_charArray) (JR.i32 (- l_widthEdge (jm_getXOffset_0 l_countedLayerInterfaceFactory))) l_y 0)
                (setf l_count (JR.i32 (+ l_count 1))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (> l_count 0)
            (progn
            (jm_setColor_1 l_graphics (JR.lexicalField this 'f_countedPartsBorder))
            (jm_drawRect_4 l_graphics (JR.i32 (- l_lastWidth (JR.i32 (+ (CountedLayersHudPaintable.jstatic_XXStringWidth) (JR.lexicalField this 'f_dropSize))))) 40 (JR.i32 (+ (CountedLayersHudPaintable.jstatic_XXStringWidth) (JR.lexicalField this 'f_dropSize))) (JR.i32 (+ (JR.i32 (* l_count (JR.lexicalField this 'f_height))) 3))))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this CountedLayersHudPaintable) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "CountedLayersHudPaintable" "PaintableInterface")
(JR.inheritStatics "CountedLayersHudPaintable" "UpdateMyFontInterface")


(JR.classPackage "CountedLayersHudPaintable" "org.allbinary.game.part")

