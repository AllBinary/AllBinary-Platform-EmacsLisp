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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointInfoHudPaintable (SelectionHudPaintable)
  ((f_keyvalueDrawString :initform nil)
   (f_rtsLayerP :initform nil)
   (f_textLine2Y :initform 0)))

    
(defun WaypointInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'WaypointInfoHudPaintable)))
    (WaypointInfoHudPaintable.jinit_0 this)
    this))

(defun WaypointInfoHudPaintable.jinit_0 (this)
  (JR.superInit "SelectionHudPaintable" 0 this)
    
    (setf (slot-value this 'f_rtsLayerP) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keyvalueDrawString) (KeyValueDrawString.jnew_2 "Owner: " (JR.lexicalField this 'f_textX)))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this WaypointInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_textLine2Y) (JR.i32 (+ (JR.lexicalField this 'f_y) (jm_getHeight_0 l_font))))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this WaypointInfoHudPaintable))
  (let (l_rtsLayer)
    (cl-block jreturn
        (setf l_rtsLayer (JR.lexicalField this 'f_rtsLayerP))
        (jm_setName_1 this (jm_getName_0 l_rtsLayer))
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 l_rtsLayer))
        (jm_update_1 (JR.lexicalField this 'f_keyvalueDrawString) (jm_getName_0 (jm_getParentLayer_0 l_rtsLayer))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (cl-defgeneric jm_setRtsLayer_1 (this p1)))
(cl-defmethod jm_setRtsLayer_1 ((this WaypointInfoHudPaintable) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsLayerP) l_rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (cl-defgeneric jm_getRtsLayer_0 (this)))
(cl-defmethod jm_getRtsLayer_0 ((this WaypointInfoHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsLayerP)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this WaypointInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_paint_1) this l_graphics)
        (jm_paint_2 (JR.lexicalField this 'f_keyvalueDrawString) l_graphics (JR.lexicalField this 'f_textLine2Y))
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) l_graphics (JR.lexicalField this 'f_imageX) (JR.lexicalField this 'f_y))))))
(JR.inheritStatics "WaypointInfoHudPaintable" "SelectionHudPaintable")


(JR.classPackage "WaypointInfoHudPaintable" "org.allbinary.game.layer.waypoint")

