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
;;;; package org.allbinary.game.layer.geographic.map

(defclass MiniMapLayer (AllBinaryLayer)
  ((f_allBinaryTiledLayer :initform nil)
   (f_geographicMapCellPositionFactory :initform nil)
   (f_list :initform nil)
   (f_basicColorList :initform nil)
   (f_positionList :initform nil)
   (f_animationInterface :initform nil)))

(JR.registerInterfaces (quote MiniMapLayer) (quote (GeographicMapCellPositionEventListenerInterface )))

    
(defun MiniMapLayer.jnew_2 (l_geographicMapInterface l_viewPosition)
  (let ((this (make-instance 'MiniMapLayer)))
    (MiniMapLayer.jinit_2 this l_geographicMapInterface l_viewPosition)
    this))

(defun MiniMapLayer.jinit_2 (this l_geographicMapInterface l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 (jm_getY_0 l_viewPosition)) (jm_getWidth_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface)) (jm_getHeight_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))) l_viewPosition)
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_allBinaryTiledLayer) (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf (JR.lexicalField this 'f_animationInterface) (CircleFilledAnimation.jnew_3 (jm_getCellWidth_0 (JR.lexicalField this 'f_allBinaryTiledLayer)) (jm_getCellHeight_0 (JR.lexicalField this 'f_allBinaryTiledLayer)) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_basicColorList) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_positionList) (BasicArrayListD.jnew_0))
        (jm_addListener_1 (GeographicMapCellPositionEventHandler.jm_getInstance_0) this)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this MiniMapLayer))
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 (JR.lexicalField this 'f_allBinaryTiledLayer) (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this MiniMapLayer) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onRemoveGeographicMapCellPositionEvent_1) (cl-defgeneric jm_onRemoveGeographicMapCellPositionEvent_1 (this p1)))
(cl-defmethod jm_onRemoveGeographicMapCellPositionEvent_1 ((this MiniMapLayer) l_geographicMapCellPositionEvent)
  (let (l_colorCompositeInterface l_index)
    (cl-block jreturn
        (setf l_colorCompositeInterface (jm_getSource_0 l_geographicMapCellPositionEvent))
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_list) l_colorCompositeInterface))
        (if (>= l_index 0)
            (progn
            (jm_removeAt_1 (JR.lexicalField this 'f_list) l_index)
            (jm_removeAt_1 (JR.lexicalField this 'f_basicColorList) l_index)
            (jm_removeAt_1 (JR.lexicalField this 'f_positionList) l_index))))))

    
(unless (fboundp 'jm_onGeographicMapCellPositionEvent_1) (cl-defgeneric jm_onGeographicMapCellPositionEvent_1 (this p1)))
(cl-defmethod jm_onGeographicMapCellPositionEvent_1 ((this MiniMapLayer) l_geographicMapCellPositionEvent)
  (let (l_colorCompositeInterface l_layerIndex l_size l_nextColorCompositeInterface l_index l_geographicMapCellPosition l_point l_basicColor)
    (cl-block jreturn
        (setf l_colorCompositeInterface (jm_getSource_0 l_geographicMapCellPositionEvent))
        (setf l_layerIndex (JR.i32 (- 1)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (setf l_nextColorCompositeInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextColorCompositeInterface (jm_get_1 (JR.lexicalField this 'f_list) l_index))
            (if (eq l_nextColorCompositeInterface l_colorCompositeInterface)
                (progn
                (setf l_layerIndex l_index)
                (cl-return-from jbreak))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_geographicMapCellPosition (jm_getInstance_1 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getGeographicMapCellPosition_0 l_geographicMapCellPositionEvent)))
        (setf l_point (jm_getPoint_0 l_geographicMapCellPosition))
        (if (= l_layerIndex (JR.i32 (- 1)))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_colorCompositeInterface)
            (setf l_basicColor (jm_getBasicColorP_0 l_colorCompositeInterface))
            (jm_add_1 (JR.lexicalField this 'f_basicColorList) l_basicColor)
            (jm_add_1 (JR.lexicalField this 'f_positionList) l_point)
            (setf l_layerIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_basicColorList)) 1))))
            (progn
            (jm_set_2 (JR.lexicalField this 'f_positionList) l_layerIndex l_point))))))

    
(unless (fboundp 'jm_paintDots_1) (cl-defgeneric jm_paintDots_1 (this p1)))
(cl-defmethod jm_paintDots_1 ((this MiniMapLayer) l_graphics)
  (let (l_localPositionList l_localBasicColorList l_length l_point l_basicColor l_index)
    (cl-block jreturn
        (setf l_localPositionList (JR.lexicalField this 'f_positionList))
        (setf l_localBasicColorList (JR.lexicalField this 'f_basicColorList))
        (setf l_length (jm_size_0 l_localPositionList))
        (setf l_point nil)
        (setf l_basicColor nil)
        (progn
            (setf l_index l_length)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_point (jm_get_1 l_localPositionList l_index))
            (setf l_basicColor (jm_get_1 l_localBasicColorList l_index))
            (jm_setColor_1 l_graphics (jm_intValue_0 l_basicColor))
            (jm_setBasicColorP_1 (JR.lexicalField this 'f_animationInterface) l_basicColor)
            (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (+ (jm_getX_0 l_point) (JR.lexicalField this 'f_x))) (JR.i32 (+ (jm_getY_0 l_point) (JR.lexicalField this 'f_y)))))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MiniMapLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_allBinaryTiledLayer) l_graphics)
        (jm_paintDots_1 this l_graphics)))))
(JR.inheritStatics "MiniMapLayer" "AllBinaryLayer")
(JR.inheritStatics "MiniMapLayer" "GeographicMapCellPositionEventListenerInterface")


(JR.classPackage "MiniMapLayer" "org.allbinary.game.layer.geographic.map")

