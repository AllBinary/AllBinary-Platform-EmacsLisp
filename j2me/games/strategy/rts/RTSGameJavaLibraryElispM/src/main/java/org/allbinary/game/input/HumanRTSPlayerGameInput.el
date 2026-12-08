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

(defclass HumanRTSPlayerGameInput (RTSPlayerGameInput)
  ((f_isDragging :initform nil)
   (f_gameStateFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_PRESSED :initform nil)
   (f_RELEASED :initform nil)
   (f_touchButtonsBuilderFactory :initform nil)
   (f_notYoursGameNotificationEvent :initform nil)
   (f_selectedRtsLayer :initform nil)
   (f_startPoint :initform nil)
   (f_endPoint :initform nil)
   (f_POSSIBLE :initform nil)
   (f_AT :initform nil)
   (f_METHOD :initform nil)
   (f_ADDING :initform nil)
   (f_SPACE :initform nil)
   (f_multiSelectPaintable :initform nil)))

(JR.registerInterfaces (quote HumanRTSPlayerGameInput) (quote (BaseMotionGestureEventListener )))

    
(defun HumanRTSPlayerGameInput.jnew_8 (l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface l_touchButtonsBuilderFactory)
  (let ((this (make-instance 'HumanRTSPlayerGameInput)))
    (HumanRTSPlayerGameInput.jinit_8 this l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface l_touchButtonsBuilderFactory)
    this))

(defun HumanRTSPlayerGameInput.jinit_8 (this l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface l_touchButtonsBuilderFactory)
  (let (l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "RTSPlayerGameInput" 7 this l_gameCanvas l_inputList l_playerInputId l_towerInfoPaintable l_rtsPlayerLayerInterface l_layerPositionFinderInterface l_selectRTSLayerVisitorFactoryInterface)
    (setf (slot-value this 'f_isDragging) nil)
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_PRESSED) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
    (setf (slot-value this 'f_RELEASED) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
    
    
    (setf (slot-value this 'f_selectedRtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_POSSIBLE) "Possible: ")
    (setf (slot-value this 'f_AT) "At: ")
    (setf (slot-value this 'f_METHOD) "makeSelection")
    (setf (slot-value this 'f_ADDING) "Adding: ")
    (setf (slot-value this 'f_SPACE) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
    (setf (slot-value this 'f_multiSelectPaintable) (MultiSelectPaintable.jnew_0)) nil)
        (setf (JR.lexicalField this 'f_touchButtonsBuilderFactory) l_touchButtonsBuilderFactory)
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_notYoursGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NOT_YOURS) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this HumanRTSPlayerGameInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_notYoursGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_processDraggingMotionInput_1) (cl-defgeneric jm_processDraggingMotionInput_1 (this p1)))
(cl-defmethod jm_processDraggingMotionInput_1 ((this HumanRTSPlayerGameInput) l_layerManager)
  (let (l_motionGestureEvent l_motionGestureInput l_rtsFormInput l_point l_previousRtsFormInput)
    (cl-block jreturn
        (setf l_motionGestureEvent (jm_get_1 (jm_getMotionGestureInputList_0 this) (JR.i32 (- (jm_size_0 (jm_getMotionGestureInputList_0 this)) 1))))
        (setf l_motionGestureInput (jm_getMotionGesture_0 l_motionGestureEvent))
        (setf l_rtsFormInput (jm_getSelectedRtsFormInput_0 this))
        (if (eq l_motionGestureInput (JR.lexicalField this 'f_PRESSED))
            (progn
            (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
            (if (jm_isInForm_1 (jm_getCurrentScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)) l_point)
                (progn
                (setf (JR.lexicalField this 'f_isDragging) (jm_processSticky_4 l_rtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) l_layerManager l_point)))))
            (if (eq l_motionGestureInput (JR.lexicalField this 'f_RELEASED))
            (progn
            (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
            (if (jm_isInForm_1 (jm_getCurrentScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)) l_point)
                (progn
                (jm_processAtPoint_4 l_rtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) l_layerManager l_point))
                (if (jm_isStickyItemSelected_0 l_rtsFormInput)
                (progn
                (setf l_previousRtsFormInput l_rtsFormInput)
                (jm_select_1 this l_motionGestureEvent)
                (jm_selectAllPreselected_0 (jm_getSelectedBuildingPlayerGameInput_0 this))
                (jm_processAtPoint_4 l_previousRtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) l_layerManager l_point)
                (jm_deselectAllPreselected_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
                (progn
                (jm_select_1 this l_motionGestureEvent))))
            (jm_setStickyItemSelected_1 l_rtsFormInput nil)
            (jm_setSelectedStickyItem_1 l_rtsFormInput (ABCustomItem.jm_getNullInstance_0))
            (jm_setSelectedStickyItemIndex_1 l_rtsFormInput (JR.i32 (- 1)))
            (cl-return-from jreturn t))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_makeSelection_0) (cl-defgeneric jm_makeSelection_0 (this)))
(cl-defmethod jm_makeSelection_0 ((this HumanRTSPlayerGameInput))
  (let (l_rtsLayerList l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_stringBuffer l_rtsLayer l_viewPosition l_index l_gameLayer l_lastRTSLayer)
    (cl-block jreturn
        (setf l_rtsLayerList (slot-value (jm_getPlayerOwnedRTSLayers_0 (jm_getRtsPlayerLayerInterface_0 this)) 'f_rtsLayerList))
        (setf l_rectX1 (jm_getX_0 (JR.lexicalField this 'f_startPoint)))
        (setf l_rectY1 (jm_getY_0 (JR.lexicalField this 'f_startPoint)))
        (setf l_rectX2 (jm_getX_0 (JR.lexicalField this 'f_endPoint)))
        (setf l_rectY2 (jm_getY_0 (JR.lexicalField this 'f_endPoint)))
        (if (> l_rectX1 l_rectX2)
            (progn
            (setf l_rectX2 l_rectX1)
            (setf l_rectX1 (jm_getX_0 (JR.lexicalField this 'f_endPoint)))))
        (if (> l_rectY1 l_rectY2)
            (progn
            (setf l_rectY2 l_rectY1)
            (setf l_rectY1 (jm_getY_0 (JR.lexicalField this 'f_endPoint)))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_AT))
        (jm_appendint_1 l_stringBuffer l_rectX1)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPACE))
        (jm_appendint_1 l_stringBuffer l_rectY1)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPACE))
        (jm_appendint_1 l_stringBuffer l_rectX2)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPACE))
        (jm_appendint_1 l_stringBuffer l_rectY2)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD))
        (setf l_rtsLayer nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_rtsLayerList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 l_rtsLayerList l_index))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (setf l_viewPosition (jm_getViewPosition_0 l_rtsLayer))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_POSSIBLE))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_rtsLayer))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPACE))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_AT))
            (jm_appendint_1 l_stringBuffer (JR.i32 (+ (jm_getX_0 l_viewPosition) (jm_getHalfWidth_0 l_rtsLayer))))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPACE))
            (jm_appendint_1 l_stringBuffer (JR.i32 (+ (jm_getY_0 l_viewPosition) (jm_getHalfHeight_0 l_rtsLayer))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD))
            (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) l_rectX1 l_rectY1 l_rectX2 l_rectY2 (JR.i32 (+ (jm_getX_0 l_viewPosition) (jm_getHalfWidth_0 l_rtsLayer))) (JR.i32 (+ (jm_getY_0 l_viewPosition) (jm_getHalfHeight_0 l_rtsLayer))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_ADDING)) (jm_getName_0 l_rtsLayer))) this (JR.lexicalField this 'f_METHOD))
                (jm_select_0 l_rtsLayer)
                (jm_addSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) l_rtsLayer))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf l_gameLayer (jm_getLastSelectedRtsLayer_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (if (not (eq l_gameLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf l_lastRTSLayer l_gameLayer)
            (if (not (eq (jm_getScrollSelectionForm_0 l_lastRTSLayer) (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))
                (progn
                (jm_updateForm_2 this (jm_getScrollSelectionForm_0 l_lastRTSLayer) (jm_getRTSFormInput_0 l_lastRTSLayer))
                (jm_setSelectedRtsLayer_1 this l_lastRTSLayer)))))
        (jm_updatePaintable_0 this))))

    
(unless (fboundp 'jm_processSelectionBoxMotionInput_1) (cl-defgeneric jm_processSelectionBoxMotionInput_1 (this p1)))
(cl-defmethod jm_processSelectionBoxMotionInput_1 ((this HumanRTSPlayerGameInput) l_layerManager)
  (let (l_motionGestureEvent l_motionGestureInput l_point l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (jm_getMotionGestureInputList_0 this)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_motionGestureEvent (jm_get_1 (jm_getMotionGestureInputList_0 this) l_index))
            (setf l_motionGestureInput (jm_getMotionGesture_0 l_motionGestureEvent))
            (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
            (if (eq l_motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (JR.lexicalField this 'f_startPoint) l_point)
                (setf (JR.lexicalField this 'f_endPoint) l_point))
                (if (eq l_motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (setf (JR.lexicalField this 'f_endPoint) l_point)
                (jm_makeSelection_0 this)
                (setf (JR.lexicalField this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
                (setf (JR.lexicalField this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO)))
                (progn
                (setf (JR.lexicalField this 'f_endPoint) l_point)))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_processMotionInput_1) (cl-defgeneric jm_processMotionInput_1 (this p1)))
(cl-defmethod jm_processMotionInput_1 ((this HumanRTSPlayerGameInput) l_layerManager)
  (if (or (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_endDrag)
    (cl-block jreturn
        (if (> (jm_size_0 (jm_getMotionGestureInputList_0 this)) 0)
            (progn
            (setf l_endDrag (jm_processDraggingMotionInput_1 this l_layerManager))
            (if (not (JR.lexicalField this 'f_isDragging))
                (progn
                (jm_processSelectionBoxMotionInput_1 this l_layerManager)))
            (if l_endDrag
                (progn
                (setf (JR.lexicalField this 'f_isDragging) nil)))))
        (jm_clear_0 (jm_getMotionGestureInputList_0 this))))))

    
(unless (fboundp 'jm_setSelectedRtsFormInput_1) (cl-defgeneric jm_setSelectedRtsFormInput_1 (this p1)))
(cl-defmethod jm_setSelectedRtsFormInput_1 ((this HumanRTSPlayerGameInput) l_selectedRtsFormInput)
  (if (or (and l_selectedRtsFormInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'RTSFormInput) (not (JR.instanceOf l_selectedRtsFormInput 'RTSFormInput)))) (cl-call-next-method)
  (let (l_logUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_selectedRtsFormInput))) this "setSelectedRtsFormInput")
        (JR.superCall (quote RTSPlayerGameInput) (function jm_setSelectedRtsFormInput_1) this l_selectedRtsFormInput)
        (jm_setSelectedRtsLayer_1 this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))))

    
(unless (fboundp 'jm_updateFormForLayer_1) (cl-defgeneric jm_updateFormForLayer_1 (this p1)))
(cl-defmethod jm_updateFormForLayer_1 ((this HumanRTSPlayerGameInput) l_rtsLayer)
  (let (l_scrollSelectionForm)
    (cl-block jreturn
        (setf l_scrollSelectionForm (jm_getScrollSelectionForm_0 l_rtsLayer))
        (if (and (not (eq l_scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))) (eq (aref (jm_getGroupInterface_0 (jm_getRtsPlayerLayerInterface_0 this)) 0) (aref (jm_getGroupInterface_0 l_rtsLayer) 0)))
            (progn
            (jm_updateForm_2 this l_scrollSelectionForm (jm_getRTSFormInput_0 l_rtsLayer))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (jm_setSelectedRtsLayer_1 this l_rtsLayer))
            (progn
            (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) (jm_getBuildingScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))

    
(unless (fboundp 'jm_updateForm_2) (cl-defgeneric jm_updateForm_2 (this p1 p2)))
(cl-defmethod jm_updateForm_2 ((this HumanRTSPlayerGameInput) l_scrollSelectionForm l_rtfFormInput)
  (let ()
    (cl-block jreturn
        (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) l_scrollSelectionForm)
        (jm_setSelectedRtsFormInput_1 this l_rtfFormInput))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_2) (cl-defgeneric jm_setSelectedRTSLayer_2 (this p1 p2)))
(cl-defmethod jm_setSelectedRTSLayer_2 ((this HumanRTSPlayerGameInput) l_rtSLayer l_geographicMapCellPosition)
  (if (or (and l_rtSLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_rtSLayer 'CollidableDestroyableDamageableLayer))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_gameCanvas l_endLevelNoBuildingSelectedTouchButtonsBuilder l_rtsLayer l_endLevelTouchButtonsBuilder)
    (cl-block jreturn
        (if (and (not (eq l_rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (not (eq (aref (jm_getGroupInterface_0 (jm_getRtsPlayerLayerInterface_0 this)) 0) (aref (jm_getGroupInterface_0 l_rtSLayer) 0))))
            (progn
            (jm_add_1 (jm_getRtsPlayerLayerInterface_0 this) (ErrorSound.jm_getInstance_0))
            (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_notYoursGameNotificationEvent))
            (cl-return-from jreturn)))
        (setf l_gameCanvas (jm_getGameCanvas_0 this))
        (if (not (eq l_rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_add_1 (jm_getRtsPlayerLayerInterface_0 this) (SelectBuildingSound.jm_getInstance_0))
            (setf l_rtsLayer l_rtSLayer)
            (jm_select_0 l_rtsLayer)
            (jm_updateFormForLayer_1 this l_rtsLayer)
            (if (eq (jm_getGameState_0 l_gameCanvas) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                (progn
                (if (jm_isSelfUpgradeable_0 l_rtsLayer)
                    (progn
                    (jm_updateCurrentTouchInputFactory_1 l_gameCanvas (RTSTouchButtonsBuilder.jnew_0)))
                    (progn
                    (jm_updateCurrentTouchInputFactory_1 l_gameCanvas (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))))
                (progn
                (setf l_endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder.jnew_0))
                (if (not (null (JR.lexicalField this 'f_touchButtonsBuilderFactory)))
                    (progn
                    (jm_add_1 l_endLevelTouchButtonsBuilder (jm_getInstance_0 (JR.lexicalField this 'f_touchButtonsBuilderFactory)))))
                (jm_updateCurrentTouchInputFactory_1 l_gameCanvas l_endLevelTouchButtonsBuilder))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Set Player Default Form" this "setSelectedRTSLayer")
            (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) (jm_getBuildingScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (if (eq (jm_getGameState_0 l_gameCanvas) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                (progn
                (jm_updateCurrentTouchInputFactory_1 l_gameCanvas (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))
                (progn
                (setf l_endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0))
                (if (not (null (JR.lexicalField this 'f_touchButtonsBuilderFactory)))
                    (progn
                    (jm_add_1 l_endLevelNoBuildingSelectedTouchButtonsBuilder (jm_getInstance_0 (JR.lexicalField this 'f_touchButtonsBuilderFactory)))))
                (jm_updateCurrentTouchInputFactory_1 l_gameCanvas l_endLevelNoBuildingSelectedTouchButtonsBuilder)))))
        (jm_setSelectedGeographicCellPosition_1 (jm_getSelectedRtsFormInput_0 this) l_geographicMapCellPosition)
        (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) l_rtSLayer)
        (jm_updatePaintable_0 this)))))

    
(unless (fboundp 'jm_updatePaintable_0) (cl-defgeneric jm_updatePaintable_0 (this)))
(cl-defmethod jm_updatePaintable_0 ((this HumanRTSPlayerGameInput))
  (let (l_list l_rtsLayer l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (setf l_list (jm_getSelectedBasicArrayList_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (if (> (jm_size_0 l_list) 1)
            (progn
            (setf l_geographicMapCompositeInterface (jm_getGameCanvas_0 this))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (jm_setBasicColorP_1 (JR.lexicalField this 'f_multiSelectPaintable) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
            (jm_update_1 (JR.lexicalField this 'f_multiSelectPaintable) l_list)
            (jm_updateRTSLayerInfoSelection_1 (jm_getRTSLayerInfoPaintable_0 this) (JR.lexicalField this 'f_multiSelectPaintable)))
            (if (= (jm_size_0 l_list) 1)
            (progn
            (setf l_rtsLayer (jm_get_1 l_list 0))
            (jm_updateRTSLayerInfoSelection_1 (jm_getRTSLayerInfoPaintable_0 this) (jm_createHudPaintable_0 l_rtsLayer)))
            (progn
            (jm_updateRTSLayerInfoInit_1 (jm_getRTSLayerInfoPaintable_0 this) (NullInitUpdatePaintable.jm_getInstance_0))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HumanRTSPlayerGameInput) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_rectX1 l_rectY1 l_rectX2 l_rectY2)
    (cl-block jreturn
        (JR.superCall (quote RTSPlayerGameInput) (function jm_paint_1) this l_graphics)
        (if (and (not (eq (JR.lexicalField this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))) (not (eq (JR.lexicalField this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))))
            (progn
            (jm_setColor_1 l_graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
            (setf l_rectX1 (jm_getX_0 (JR.lexicalField this 'f_startPoint)))
            (setf l_rectY1 (jm_getY_0 (JR.lexicalField this 'f_startPoint)))
            (setf l_rectX2 (jm_getX_0 (JR.lexicalField this 'f_endPoint)))
            (setf l_rectY2 (jm_getY_0 (JR.lexicalField this 'f_endPoint)))
            (if (> l_rectX1 l_rectX2)
                (progn
                (setf l_rectX2 l_rectX1)
                (setf l_rectX1 (jm_getX_0 (JR.lexicalField this 'f_endPoint)))))
            (if (> l_rectY1 l_rectY2)
                (progn
                (setf l_rectY2 l_rectY1)
                (setf l_rectY1 (jm_getY_0 (JR.lexicalField this 'f_endPoint)))))
            (jm_drawRect_4 l_graphics l_rectX1 l_rectY1 (JR.i32 (- l_rectX2 l_rectX1)) (JR.i32 (- l_rectY2 l_rectY1)))))))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this HumanRTSPlayerGameInput) l_motionGestureEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (jm_getMotionGestureInputList_0 this) l_motionGestureEvent))))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (cl-defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onScrolledMotionGestureEvent_1 ((this HumanRTSPlayerGameInput) l_motionGestureEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedRtsLayer_0) (cl-defgeneric jm_getSelectedRtsLayer_0 (this)))
(cl-defmethod jm_getSelectedRtsLayer_0 ((this HumanRTSPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedRtsLayer)))))

    
(unless (fboundp 'jm_setSelectedRtsLayer_1) (cl-defgeneric jm_setSelectedRtsLayer_1 (this p1)))
(cl-defmethod jm_setSelectedRtsLayer_1 ((this HumanRTSPlayerGameInput) l_selectedRtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedRtsLayer) l_selectedRtsLayer))))
(JR.inheritStatics "HumanRTSPlayerGameInput" "RTSPlayerGameInput")
(JR.inheritStatics "HumanRTSPlayerGameInput" "BaseMotionGestureEventListener")


(JR.classPackage "HumanRTSPlayerGameInput" "org.allbinary.game.input")

