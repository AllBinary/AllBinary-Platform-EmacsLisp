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
;;;; package org.allbinary.game.layer.geological.resources

(defclass GeologicalResourceInfoHudPaintable (WaypointInfoHudPaintable)
  ((f_keyvalueDrawString :initform nil)
   (f_fontHeight :initform 0)))

(defvar GeologicalResourceInfoHudPaintable.jcell_RESOURCES :jnone)
(defun GeologicalResourceInfoHudPaintable.jstatic_RESOURCES ()
  (when (eq GeologicalResourceInfoHudPaintable.jcell_RESOURCES :jnone) (setq GeologicalResourceInfoHudPaintable.jcell_RESOURCES nil) (setq GeologicalResourceInfoHudPaintable.jcell_RESOURCES "Resources: "))
  GeologicalResourceInfoHudPaintable.jcell_RESOURCES)
(defun GeologicalResourceInfoHudPaintable.jset_RESOURCES (value) (setq GeologicalResourceInfoHudPaintable.jcell_RESOURCES value))
(gv-define-simple-setter GeologicalResourceInfoHudPaintable.jstatic_RESOURCES GeologicalResourceInfoHudPaintable.jset_RESOURCES)

    
(defun GeologicalResourceInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'GeologicalResourceInfoHudPaintable)))
    (GeologicalResourceInfoHudPaintable.jinit_0 this)
    this))

(defun GeologicalResourceInfoHudPaintable.jinit_0 (this)
  (JR.superInit "WaypointInfoHudPaintable" 0 this)
    
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keyvalueDrawString) (KeyValueDrawCharArray.jnew_2 (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES) (JR.lexicalField this 'f_textX)))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this GeologicalResourceInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (JR.superCall (quote WaypointInfoHudPaintable) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (JR.i32 (* 2 (jm_getHeight_0 l_font))))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this GeologicalResourceInfoHudPaintable))
  (let (l_rtsLayer l_list l_total l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (JR.superCall (quote WaypointInfoHudPaintable) (function jm_updateSelectionInfo_0) this)
        (setf l_rtsLayer (JR.lexicalField this 'f_rtsLayerP))
        (setf l_list (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value l_rtsLayer 'f_geographicMapCellPositionAreaBase)))
        (setf l_total 0)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_geographicMapCellPosition (jm_get_1 l_list l_index))
            (setf l_total (JR.i32 (+ l_total (jm_getTotal_0 (jm_getGeologicalResource_0 l_geographicMapCellPosition)))))))))
        (jm_update_2 (JR.lexicalField this 'f_keyvalueDrawString) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) l_total) (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GeologicalResourceInfoHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote WaypointInfoHudPaintable) (function jm_paint_1) this l_graphics)
        (jm_paint_2 (JR.lexicalField this 'f_keyvalueDrawString) l_graphics (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_fontHeight))))))))
(JR.inheritStatics "GeologicalResourceInfoHudPaintable" "WaypointInfoHudPaintable")


(JR.classPackage "GeologicalResourceInfoHudPaintable" "org.allbinary.game.layer.geological.resources")

