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
;;;; package org.allbinary.game.input.form

(defclass VisibleCellPositionsSingleton (JObject)
  ((f_stationaryVisibleCellPositions :initform nil)
   (f_visibleCellPositions :initform nil)
   (f_currentlyVisibleCellPositions :initform nil)
   (f_ALL_VISIBLE_TILEDLAYER :initform nil)
   (f_simpleTiledLayer :initform nil)
   (f_paintSimpleTiledLayer :initform nil)
   (f_currentIndex :initform 0)))

(JR.registerInterfaces (quote VisibleCellPositionsSingleton) (quote (BuildingEventListenerInterface ScrollMapEventListenerInterface )))

(defvar VisibleCellPositionsSingleton.jcell_instance :jnone)
(defun VisibleCellPositionsSingleton.jstatic_instance ()
  (when (eq VisibleCellPositionsSingleton.jcell_instance :jnone) (setq VisibleCellPositionsSingleton.jcell_instance nil) (setq VisibleCellPositionsSingleton.jcell_instance (VisibleCellPositionsSingleton.jnew_0)))
  VisibleCellPositionsSingleton.jcell_instance)
(defun VisibleCellPositionsSingleton.jset_instance (value) (setq VisibleCellPositionsSingleton.jcell_instance value))
(gv-define-simple-setter VisibleCellPositionsSingleton.jstatic_instance VisibleCellPositionsSingleton.jset_instance)

    
(defun VisibleCellPositionsSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VisibleCellPositionsSingleton.jstatic_instance)))))

    
(defun VisibleCellPositionsSingleton.jnew_0 ()
  (let ((this (make-instance 'VisibleCellPositionsSingleton)))
    (VisibleCellPositionsSingleton.jinit_0 this)
    this))

(defun VisibleCellPositionsSingleton.jinit_0 (this)
    (setf (slot-value this 'f_stationaryVisibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_visibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_currentlyVisibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_ALL_VISIBLE_TILEDLAYER) (SimpleTiledLayer.jnew_4 0 0 0 0))
    (setf (slot-value this 'f_simpleTiledLayer) (JR.lexicalField this 'f_ALL_VISIBLE_TILEDLAYER))
    (setf (slot-value this 'f_paintSimpleTiledLayer) (JR.lexicalField this 'f_ALL_VISIBLE_TILEDLAYER))
    
  (let ()
    (cl-block jreturn
        (jm_addListenerInterface_1 (LocalPlayerBuildingEventHandler.jm_getInstance_0) this)
        (jm_addListenerInterface_1 (ScrollMapEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this VisibleCellPositionsSingleton) l_simpleTiledLayer)
  (let (l_rows l_columns)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintSimpleTiledLayer) (JR.lexicalField this 'f_ALL_VISIBLE_TILEDLAYER))
        (setf (JR.lexicalField this 'f_currentIndex) 0)
        (setf l_rows (jm_getRows_0 l_simpleTiledLayer))
        (setf l_columns (jm_getColumns_0 l_simpleTiledLayer))
        (setf (JR.lexicalField this 'f_stationaryVisibleCellPositions) (JR.newArray 0 l_rows l_columns))
        (setf (JR.lexicalField this 'f_visibleCellPositions) (JR.newArray 0 l_rows l_columns))
        (setf (JR.lexicalField this 'f_currentlyVisibleCellPositions) (JR.newArray 0 l_rows l_columns))
        (jm_setSimpleTiledLayer_1 this l_simpleTiledLayer))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this VisibleCellPositionsSingleton) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (cl-defgeneric jm_onBuildingEvent_1 (this p1)))
(cl-defmethod jm_onBuildingEvent_1 ((this VisibleCellPositionsSingleton) l_event)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintSimpleTiledLayer) (JR.lexicalField this 'f_simpleTiledLayer)))))

    
(unless (fboundp 'jm_onMoveEvent_1) (cl-defgeneric jm_onMoveEvent_1 (this p1)))
(cl-defmethod jm_onMoveEvent_1 ((this VisibleCellPositionsSingleton) l_scrollMapEvent)
  (let ()
    (cl-block jreturn
        (jm_move_2 this (jm_getDx_0 l_scrollMapEvent) (jm_getDy_0 l_scrollMapEvent)))))

    
(unless (fboundp 'jm_addStationaryCellPositions_1) (cl-defgeneric jm_addStationaryCellPositions_1 (this p1)))
(cl-defmethod jm_addStationaryCellPositions_1 ((this VisibleCellPositionsSingleton) l_list)
  (let (l_cellPosition l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_cellPosition (jm_get_1 l_list l_index))
            (setf (aref (aref (JR.lexicalField this 'f_stationaryVisibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) (JR.i32 (+ (aref (aref (JR.lexicalField this 'f_stationaryVisibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) 1))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeStationaryCellPositions_1) (cl-defgeneric jm_removeStationaryCellPositions_1 (this p1)))
(cl-defmethod jm_removeStationaryCellPositions_1 ((this VisibleCellPositionsSingleton) l_list)
  (let (l_cellPosition l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_cellPosition (jm_get_1 l_list l_index))
            (setf (aref (aref (JR.lexicalField this 'f_stationaryVisibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) (JR.i32 (- (aref (aref (JR.lexicalField this 'f_stationaryVisibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) 1))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this VisibleCellPositionsSingleton))
  (let (l_temp l_index2 l_index)
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_currentIndex) 0)
            (progn
            (setf l_temp (JR.lexicalField this 'f_currentlyVisibleCellPositions))
            (setf (JR.lexicalField this 'f_currentlyVisibleCellPositions) (JR.lexicalField this 'f_visibleCellPositions))
            (setf (JR.lexicalField this 'f_visibleCellPositions) l_temp)
            (progn
                (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_visibleCellPositions)) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (progn
                    (setf l_index2 (JR.i32 (- (length (aref (JR.lexicalField this 'f_visibleCellPositions) 0)) 1)))
                    (cl-block jbreak (while (>= l_index2 0)
                        (cl-block jcontinue
                    (setf (aref (aref (JR.lexicalField this 'f_visibleCellPositions) l_index) l_index2) (aref (aref (JR.lexicalField this 'f_stationaryVisibleCellPositions) l_index) l_index2)))
                        (setf l_index2 (JR.i32 (- l_index2 1)))))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1)))
        (if (> (JR.lexicalField this 'f_currentIndex) 10)
            (progn
            (setf (JR.lexicalField this 'f_currentIndex) 0))))))

    
(unless (fboundp 'jm_shouldProcess_0) (cl-defgeneric jm_shouldProcess_0 (this)))
(cl-defmethod jm_shouldProcess_0 ((this VisibleCellPositionsSingleton))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_currentIndex) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_addCellPositions_1) (cl-defgeneric jm_addCellPositions_1 (this p1)))
(cl-defmethod jm_addCellPositions_1 ((this VisibleCellPositionsSingleton) l_list)
  (let (l_cellPosition l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_cellPosition (jm_get_1 l_list l_index))
            (setf (aref (aref (JR.lexicalField this 'f_visibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) (JR.i32 (+ (aref (aref (JR.lexicalField this 'f_visibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) 1))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_isVisible_1) (cl-defgeneric jm_isVisible_1 (this p1)))
(cl-defmethod jm_isVisible_1 ((this VisibleCellPositionsSingleton) l_cellPosition)
  (let ()
    (cl-block jreturn
        (if (> (aref (aref (JR.lexicalField this 'f_visibleCellPositions) (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_move_2) (cl-defgeneric jm_move_2 (this p1 p2)))
(cl-defmethod jm_move_2 ((this VisibleCellPositionsSingleton) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (jm_moveDXY_2 (jm_getSimpleTiledLayer_0 this) l_dx l_dy))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this VisibleCellPositionsSingleton) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_2 (JR.lexicalField this 'f_paintSimpleTiledLayer) l_graphics (JR.lexicalField this 'f_currentlyVisibleCellPositions)))))

    
(unless (fboundp 'jm_setSimpleTiledLayer_1) (cl-defgeneric jm_setSimpleTiledLayer_1 (this p1)))
(cl-defmethod jm_setSimpleTiledLayer_1 ((this VisibleCellPositionsSingleton) l_simpleTiledLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_simpleTiledLayer) l_simpleTiledLayer))))

    
(unless (fboundp 'jm_getSimpleTiledLayer_0) (cl-defgeneric jm_getSimpleTiledLayer_0 (this)))
(cl-defmethod jm_getSimpleTiledLayer_0 ((this VisibleCellPositionsSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_simpleTiledLayer)))))
(JR.inheritStatics "VisibleCellPositionsSingleton" "BuildingEventListenerInterface")
(JR.inheritStatics "VisibleCellPositionsSingleton" "ScrollMapEventListenerInterface")


(JR.classPackage "VisibleCellPositionsSingleton" "org.allbinary.game.input.form")

