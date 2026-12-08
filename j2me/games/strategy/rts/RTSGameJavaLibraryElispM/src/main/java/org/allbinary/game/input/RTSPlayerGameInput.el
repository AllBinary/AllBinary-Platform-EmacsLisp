;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(defclass RTSPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_removeInputProcessorArray :initform nil)
   (f_inputList :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_gameCanvas :initform nil)
   (f_motionGestureInputList :initform nil)
   (f_scrollPlayerGameInput :initform nil)
   (f_selectedRTSLayerPlayerGameInput :initform nil)
   (f_towerInfoPaintable :initform nil)
   (f_rtsPlayerLayerInterface :initform nil)
   (f_layerPositionFinderInterface :initform nil)
   (f_selectedRtsFormInput :initform nil)))

    
(defun RTSPlayerGameInput.jnew_7 (l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface)
  (let ((this (make-instance 'RTSPlayerGameInput)))
    (RTSPlayerGameInput.jinit_7 this l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface)
    this))

(defun RTSPlayerGameInput.jinit_7 (this l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this l_inputList (BasicArrayListD.jnew_0) l_playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_removeInputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    
    (setf (slot-value this 'f_motionGestureInputList) (BasicArrayListD.jnew_0))
    
    
    
    
    
    (setf (slot-value this 'f_selectedRtsFormInput) (NullRTSFormInputFactory.jm_getInstance_0)) nil)
        (jm_initInputProcessors_0 this)
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)
        (setf (JR.lexicalField this 'f_inputList) l_inputList)
        (setf (JR.lexicalField this 'f_towerInfoPaintable) l_towerInfoPaintable)
        (setf (JR.lexicalField this 'f_rtsPlayerLayerInterface) l_rtsPlayerLayerInterface)
        (setf (JR.lexicalField this 'f_selectedRTSLayerPlayerGameInput) (SelectedRTSLayersPlayerGameInput.jnew_5 (jm_getRTSLayerInfoPaintable_0 this) (jm_getRtsPlayerLayerInterface_0 this) (JR.lexicalField this 'f_inputList) l_playerInputId l_selectRTSLayerVisitorFactoryInterface))
        (if (not (eq (JR.lexicalField this 'f_rtsPlayerLayerInterface) (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
            (progn
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))))
        (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 (JR.lexicalField this 'f_gameCanvas)))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf (JR.lexicalField this 'f_scrollPlayerGameInput) (ScrollMapPlayerGameInput.jnew_3 l_geographicMapInterface (JR.lexicalField this 'f_inputList) l_playerInputId))
        (setf (JR.lexicalField this 'f_layerPositionFinderInterface) l_layerPositionFinderInterface)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSPlayerGameInput) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (jm_setAllBinaryGameLayerManager_1 (JR.lexicalField this 'f_selectedRTSLayerPlayerGameInput) l_allBinaryGameLayerManager)
        (if (not (eq (JR.lexicalField this 'f_selectedRtsFormInput) (NullRTSFormInputFactory.jm_getInstance_0)))
            (progn
            (jm_setAllBinaryGameLayerManager_1 (JR.lexicalField this 'f_selectedRtsFormInput) l_allBinaryGameLayerManager))))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this RTSPlayerGameInput) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onDisplayChangeEvent")
            (jm_update_0 (jm_getRTSLayerInfoPaintable_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onDisplayChangeEvent" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (jm_processInputKey_1 (jm_getCurrentScrollSelectionForm_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)) (Canvas.jstatic_LEFT)))))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (jm_processInputKey_1 (jm_getCurrentScrollSelectionForm_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)) (Canvas.jstatic_RIGHT)))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (RTSPlayerLeftGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (RTSPlayerRightGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)) (RTSPlayerFireGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_LEFT)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_RIGHT)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (JR.lexicalField this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray))
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_removeInputProcessorArray)))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this RTSPlayerGameInput) l_layerManager)
  (let (l_size l_key l_gameKeyEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_processMotionInput_1 this l_layerManager)
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_inputList)))
            (setf l_key 0)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameKeyEvent (jm_get_1 (JR.lexicalField this 'f_inputList) l_index))
                (setf l_key (jm_getKey_0 l_gameKeyEvent))
                (jm_processInputKey_1 (jm_getScrollPlayerGameInput_0 this) l_key)
                (jm_processInputKey_1 (jm_getSelectedBuildingPlayerGameInput_0 this) l_key)
                (jm_processEvent_2 (aref (JR.lexicalField this 'f_inputProcessorArray) l_key) l_layerManager l_gameKeyEvent)
                (jm_processEvent_2 (aref (JR.lexicalField this 'f_removeInputProcessorArray) l_key) l_layerManager l_gameKeyEvent))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (jm_isIsSingleKeyProcessing_0 this)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_INPUT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processMotionInput_1) (cl-defgeneric jm_processMotionInput_1 (this p1)))
(cl-defmethod jm_processMotionInput_1 ((this RTSPlayerGameInput) l_layerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_select_1) (cl-defgeneric jm_select_1 (this p1)))
(cl-defmethod jm_select_1 ((this RTSPlayerGameInput) l_motionGestureEvent)
  (let (l_point l_geographicMapCompositeInterface l_geographicMapInterface l_allBinaryTiledLayer l_x l_y l_geographicMapCellPosition l_commonLabels l_layer l_foundRTSLayer)
    (cl-block jreturn
        (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
        (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 (JR.lexicalField this 'f_gameCanvas)))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_x (JR.i32 (+ (jm_getX_0 l_point) (jm_getXP_0 l_allBinaryTiledLayer))))
        (setf l_y (JR.i32 (+ (jm_getY_0 l_point) (jm_getYP_0 l_allBinaryTiledLayer))))
        (setf l_geographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface l_x l_y))
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
            (setf l_layer (jm_getLayerInterface_1 (JR.lexicalField this 'f_layerPositionFinderInterface) l_geographicMapCellPosition))
            (if (eq l_layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (progn
                (setf l_layer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (progn
                (setf l_geographicMapCellPosition (jm_getCellPositionAtXY_2 l_geographicMapInterface (jm_getXP_0 l_layer) (jm_getYP_0 l_layer)))))
            (setf l_foundRTSLayer l_layer)
            (jm_setSelectedRTSLayer_2 this l_foundRTSLayer l_geographicMapCellPosition))
            (progn
            (setf l_commonLabels (CommonLabels.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Off Of Map -") (slot-value l_commonLabels 'f_WIDTH_LABEL)) (jm_getWidth_0 l_allBinaryTiledLayer)) (slot-value l_commonLabels 'f_HEIGHT_LABEL)) (jm_getHeight_0 l_allBinaryTiledLayer))) this "select"))))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_2) (cl-defgeneric jm_setSelectedRTSLayer_2 (this p1 p2)))
(cl-defmethod jm_setSelectedRTSLayer_2 ((this RTSPlayerGameInput) l_rtsLayer l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) l_rtsLayer))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this RTSPlayerGameInput) l_graphics)
  (let (l_geographicMapCellPosition l_geographicMapCompositeInterface l_geographicMapInterface l_allBinaryTiledLayer l_list l_width l_height l_point l_rtsLayer l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getSelectedGeographicCellPosition_0 (jm_getSelectedRtsFormInput_0 this)))
        (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 (JR.lexicalField this 'f_gameCanvas)))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (jm_setColor_1 l_graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN)))
        (setf l_list (jm_getPaintSelectedRTSLayersList_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (setf l_width 0)
        (setf l_height 0)
        (if (> (jm_size_0 l_list) 0)
            (progn
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_rtsLayer (jm_get_1 l_list l_index))
                (setf l_width (jm_getWidth_0 l_rtsLayer))
                (setf l_height (jm_getHeight_0 l_rtsLayer))
                (jm_drawRect_4 l_graphics (JR.i32 (- (jm_getXP_0 l_rtsLayer) (jm_getXP_0 l_allBinaryTiledLayer))) (JR.i32 (- (jm_getYP_0 l_rtsLayer) (jm_getYP_0 l_allBinaryTiledLayer))) l_width l_height))
                    (setf l_index (JR.i32 (- l_index 1)))))))
            (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_point (jm_getPoint_0 l_geographicMapCellPosition))
            (setf l_width (jm_getCellWidth_0 l_allBinaryTiledLayer))
            (setf l_height (jm_getCellHeight_0 l_allBinaryTiledLayer))
            (jm_drawRect_4 l_graphics (JR.i32 (- (jm_getX_0 l_point) (jm_getXP_0 l_allBinaryTiledLayer))) (JR.i32 (- (jm_getY_0 l_point) (jm_getYP_0 l_allBinaryTiledLayer))) l_width l_height)))))))

    
(unless (fboundp 'jm_updatePaintable_0) (cl-defgeneric jm_updatePaintable_0 (this)))
(cl-defmethod jm_updatePaintable_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedBuildingPlayerGameInput_0) (cl-defgeneric jm_getSelectedBuildingPlayerGameInput_0 (this)))
(cl-defmethod jm_getSelectedBuildingPlayerGameInput_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedRTSLayerPlayerGameInput)))))

    
(unless (fboundp 'jm_getSelectedRtsFormInput_0) (cl-defgeneric jm_getSelectedRtsFormInput_0 (this)))
(cl-defmethod jm_getSelectedRtsFormInput_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedRtsFormInput)))))

    
(unless (fboundp 'jm_setSelectedRtsFormInput_1) (cl-defgeneric jm_setSelectedRtsFormInput_1 (this p1)))
(cl-defmethod jm_setSelectedRtsFormInput_1 ((this RTSPlayerGameInput) l_selectedRtsFormInput)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "RTSFormInput: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_selectedRtsFormInput))) this "setSelectedRtsFormInput")
        (setf (JR.lexicalField this 'f_selectedRtsFormInput) l_selectedRtsFormInput))))

    
(unless (fboundp 'jm_getRtsPlayerLayerInterface_0) (cl-defgeneric jm_getRtsPlayerLayerInterface_0 (this)))
(cl-defmethod jm_getRtsPlayerLayerInterface_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsPlayerLayerInterface)))))

    
(unless (fboundp 'jm_getRTSLayerInfoPaintable_0) (cl-defgeneric jm_getRTSLayerInfoPaintable_0 (this)))
(cl-defmethod jm_getRTSLayerInfoPaintable_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_towerInfoPaintable)))))

    
(unless (fboundp 'jm_getMotionGestureInputList_0) (cl-defgeneric jm_getMotionGestureInputList_0 (this)))
(cl-defmethod jm_getMotionGestureInputList_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGestureInputList)))))

    
(unless (fboundp 'jm_getGameCanvas_0) (cl-defgeneric jm_getGameCanvas_0 (this)))
(cl-defmethod jm_getGameCanvas_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameCanvas)))))

    
(unless (fboundp 'jm_isIsSingleKeyProcessing_0) (cl-defgeneric jm_isIsSingleKeyProcessing_0 (this)))
(cl-defmethod jm_isIsSingleKeyProcessing_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isSingleKeyProcessing)))))

    
(unless (fboundp 'jm_getScrollPlayerGameInput_0) (cl-defgeneric jm_getScrollPlayerGameInput_0 (this)))
(cl-defmethod jm_getScrollPlayerGameInput_0 ((this RTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scrollPlayerGameInput)))))
(JR.inheritStatics "RTSPlayerGameInput" "PlayerGameInput")


(JR.classPackage "RTSPlayerGameInput" "org.allbinary.game.input")

