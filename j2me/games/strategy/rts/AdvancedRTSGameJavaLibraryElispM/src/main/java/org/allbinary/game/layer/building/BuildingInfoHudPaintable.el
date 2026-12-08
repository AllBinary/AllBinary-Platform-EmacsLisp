;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.building

(defclass BuildingInfoHudPaintable (SelectionHudPaintable)
  ((f_logUtil :initform nil)
   (f_HEALTH :initform nil)
   (f_productivityHud :initform nil)
   (f_efficiencyHud :initform nil)
   (f_healthHud :initform nil)
   (f_maxHealthHud :initform nil)
   (f_rtsLayer :initform nil)
   (f_currentHealth :initform 0)))

(defclass BuildingInfoHudPaintable_BuildingNumberHud (NumberStringHud)
  ((f_baseTextX :initform 0)
   (f_baseY :initform 0)
   (f_row :initform 0)
   (f_prefixLength :initform 0)
   (f_positionBeforeMeasurement :initform nil)))

        
(defun BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 (l_label l_maximum l_basicHudFactory l_basicColor l_baseTextX l_baseY l_row l_prefixLength l_positionBeforeMeasurement)
  (let ((this (make-instance 'BuildingInfoHudPaintable_BuildingNumberHud)))
    (JR.rememberOuter this)
    (BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 this l_label l_maximum l_basicHudFactory l_basicColor l_baseTextX l_baseY l_row l_prefixLength l_positionBeforeMeasurement)
    this))

(defun BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 (this l_label l_maximum l_basicHudFactory l_basicColor l_baseTextX l_baseY l_row l_prefixLength l_positionBeforeMeasurement)
  (let ()
    (cl-block jreturn
            (progn (JR.superInit "NumberStringHud" 6 this l_label l_maximum (slot-value l_basicHudFactory 'f_ABSOLUTE) (slot-value l_basicHudFactory 'f_HORIZONTAL) 0 l_basicColor)
        
        
        
        
         nil)
            (setf (JR.lexicalField this 'f_baseTextX) l_baseTextX)
            (setf (JR.lexicalField this 'f_baseY) l_baseY)
            (setf (JR.lexicalField this 'f_row) l_row)
            (setf (JR.lexicalField this 'f_prefixLength) l_prefixLength)
            (setf (JR.lexicalField this 'f_positionBeforeMeasurement) l_positionBeforeMeasurement)))
  this)

        
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this BuildingInfoHudPaintable_BuildingNumberHud) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
            (if (not (JR.lexicalField this 'f_positionBeforeMeasurement))
                (progn
                (JR.superCall (quote NumberStringHud) (function jm_updateMeasurement_1) this l_graphics)))
            (setf l_font (jm_getFont_0 l_graphics))
            (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (+ (JR.lexicalField this 'f_baseTextX) (JR.i32 (* (JR.lexicalField this 'f_prefixLength) (jm_getHeight_0 l_font))))))
            (setf (JR.lexicalField this 'f_updateMaxHeight) (JR.i32 (+ (JR.lexicalField this 'f_baseY) (JR.i32 (* (JR.lexicalField this 'f_row) (jm_getHeight_0 l_font))))))
            (if (JR.lexicalField this 'f_positionBeforeMeasurement)
                (progn
                (JR.superCall (quote NumberStringHud) (function jm_updateMeasurement_1) this l_graphics)))))))
(JR.inheritStatics "BuildingInfoHudPaintable_BuildingNumberHud" "NumberStringHud")


(defvar BuildingInfoHudPaintable.jcell_instance :jnone)
(defun BuildingInfoHudPaintable.jstatic_instance ()
  (when (eq BuildingInfoHudPaintable.jcell_instance :jnone) (setq BuildingInfoHudPaintable.jcell_instance nil) (setq BuildingInfoHudPaintable.jcell_instance (BuildingInfoHudPaintable.jnew_0)))
  BuildingInfoHudPaintable.jcell_instance)
(defun BuildingInfoHudPaintable.jset_instance (value) (setq BuildingInfoHudPaintable.jcell_instance value))
(gv-define-simple-setter BuildingInfoHudPaintable.jstatic_instance BuildingInfoHudPaintable.jset_instance)

    
(defun BuildingInfoHudPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BuildingInfoHudPaintable.jstatic_instance)))))

    
(defun BuildingInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'BuildingInfoHudPaintable)))
    (BuildingInfoHudPaintable.jinit_0 this)
    this))

(defun BuildingInfoHudPaintable.jinit_0 (this)
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_HEALTH) "Health:")
    
    
    
    
    (setf (slot-value this 'f_rtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_currentHealth) 0)
  (let (l_numberStringHudFactory l_productivityHud l_efficiencyHud l_healthHud l_maxHealthHud l_basicHudFactory l_basicColor l_textX l_y l_commonStrings)
    (cl-block jreturn
        (setf l_numberStringHudFactory (NumberStringHudFactory.jm_getInstance_0))
        (setf l_productivityHud (slot-value l_numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf l_efficiencyHud (slot-value l_numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf l_healthHud (slot-value l_numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf l_maxHealthHud (slot-value l_numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (condition-case jcaught (progn
            (setf l_basicHudFactory (BasicHudFactory.jm_getInstance_0))
            (setf l_basicColor (jm_getBasicColorP_0 this))
            (setf l_textX (JR.lexicalField this 'f_textX))
            (setf l_y (JR.lexicalField this 'f_y))
            (setf l_productivityHud (let ((*JR.enclosingInstance* this)) (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Productivity:" 999 l_basicHudFactory l_basicColor l_textX l_y 1 0 t)))
            (setf l_efficiencyHud (let ((*JR.enclosingInstance* this)) (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Efficiency:" 999 l_basicHudFactory l_basicColor l_textX l_y 2 0 nil)))
            (setf l_healthHud (let ((*JR.enclosingInstance* this)) (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 (JR.lexicalField this 'f_HEALTH) 99999 l_basicHudFactory l_basicColor l_textX l_y 3 0 t)))
            (setf l_maxHealthHud (let ((*JR.enclosingInstance* this)) (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "/ " 99999 l_basicHudFactory l_basicColor l_textX l_y 3 (JR.i32 (+ (length (JR.lexicalField this 'f_HEALTH)) 1)) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_productivityHud) l_productivityHud)
        (setf (JR.lexicalField this 'f_efficiencyHud) l_efficiencyHud)
        (setf (JR.lexicalField this 'f_healthHud) l_healthHud)
        (setf (JR.lexicalField this 'f_maxHealthHud) l_maxHealthHud)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this BuildingInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font l_totalLength)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf l_totalLength (JR.i32 (+ (length (JR.lexicalField this 'f_HEALTH)) (jm_getTotalDigits_1 (MathUtil.jm_getInstance_0) (JR.lexicalField this 'f_currentHealth)))))
        (jm_setX_1 (JR.lexicalField this 'f_maxHealthHud) (JR.i32 (+ (JR.lexicalField this 'f_textX) (MyFontProcessor.jm_defaultStringWidth_2 l_font l_totalLength))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this BuildingInfoHudPaintable) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_setBasicColorP_1) this l_basicColor)
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_productivityHud) l_basicColor)
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_efficiencyHud) l_basicColor)
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_healthHud) l_basicColor)
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_maxHealthHud) l_basicColor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BuildingInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_paint_1) this l_graphics)
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_productivityHud) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_efficiencyHud) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_healthHud) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_maxHealthHud) l_graphics)
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) l_graphics (JR.lexicalField this 'f_imageX) (JR.lexicalField this 'f_y))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this BuildingInfoHudPaintable))
  (let (l_buildingLayer)
    (cl-block jreturn
        (setf l_buildingLayer (JR.lexicalField this 'f_rtsLayer))
        (jm_setName_1 this (jm_getName_0 l_buildingLayer))
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 l_buildingLayer))
        (jm_set_1 (JR.lexicalField this 'f_productivityHud) (jm_getProductivity_0 l_buildingLayer))
        (jm_set_1 (JR.lexicalField this 'f_efficiencyHud) (JR.idiv (jm_getEfficiency_0 l_buildingLayer) 100))
        (setf (JR.lexicalField this 'f_currentHealth) (jm_getHealth_0 (jm_getHealthInterface_0 l_buildingLayer)))
        (jm_set_1 (JR.lexicalField this 'f_healthHud) (JR.lexicalField this 'f_currentHealth))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
        (jm_set_1 (JR.lexicalField this 'f_maxHealthHud) (jm_getMaxHealth_0 (jm_getHealthInterface_0 l_buildingLayer))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (cl-defgeneric jm_setRtsLayer_1 (this p1)))
(cl-defmethod jm_setRtsLayer_1 ((this BuildingInfoHudPaintable) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsLayer) l_rtsLayer))))
(JR.inheritStatics "BuildingInfoHudPaintable" "SelectionHudPaintable")


(JR.classPackage "BuildingInfoHudPaintable" "org.allbinary.game.layer.building")

