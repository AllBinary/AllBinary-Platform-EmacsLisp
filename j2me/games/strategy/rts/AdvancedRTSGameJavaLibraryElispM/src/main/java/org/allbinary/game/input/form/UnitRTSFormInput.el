;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.form

(defclass UnitRTSFormInput (RTSFormInput)
  ((f_noMoneyGameNotificationEvent :initform nil)
   (f_newUnitGameNotificationEvent :initform nil)))

(defvar UnitRTSFormInput.jcell_DECAL_ID :jnone)
(defun UnitRTSFormInput.jstatic_DECAL_ID ()
  (when (eq UnitRTSFormInput.jcell_DECAL_ID :jnone) (setq UnitRTSFormInput.jcell_DECAL_ID nil) (setq UnitRTSFormInput.jcell_DECAL_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 23)))
  UnitRTSFormInput.jcell_DECAL_ID)
(defun UnitRTSFormInput.jset_DECAL_ID (value) (setq UnitRTSFormInput.jcell_DECAL_ID value))
(gv-define-simple-setter UnitRTSFormInput.jstatic_DECAL_ID UnitRTSFormInput.jset_DECAL_ID)

    
(defun UnitRTSFormInput.jnew_1 (l_groupInterface)
  (let ((this (make-instance 'UnitRTSFormInput)))
    (UnitRTSFormInput.jinit_1 this l_groupInterface)
    this))

(defun UnitRTSFormInput.jinit_1 (this l_groupInterface)
  (let (l_smallIntegerSingletonFactory l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this l_groupInterface)
    
     nil)
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_newUnitGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NEW_UNIT) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (jm_put_2 (jm_getHashtable_0 this) (WorkWaypoint.jstatic_ID) (jm_getAt_1 l_smallIntegerSingletonFactory 50))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this UnitRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_newUnitGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_processGameSpecific_5) (cl-defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processGameSpecific_5 ((this UnitRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_itemIndex)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let (l_associatedRtsLayer2 l_geographicMapCellPositionArea l_geographicMapCellPosition l_selectedCellPoint l_positionedLayer l_geographicMapCompositeInterface l_geographicMapInterface l_cellPoint l_rtsLayer)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_process_1) this l_layerManager)
        (setf l_associatedRtsLayer2 l_associatedRtsLayer)
        (setf l_geographicMapCellPositionArea (slot-value l_associatedRtsLayer2 'f_geographicMapCellPositionAreaBase))
        (setf l_geographicMapCellPosition (jm_getNextSurroundingGeographicMapCellPosition_0 l_geographicMapCellPositionArea))
        (jm_put_2 (jm_getHashtable_0 this) (Layer.jstatic_ID) l_associatedRtsLayer)
        (jm_put_2 (jm_getHashtable_0 this) (UnitRTSFormInput.jstatic_DECAL_ID) (jm_getDecalBasicColor_0 l_rtsPlayerLayerInterface))
        (if (eq (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (jm_getInstance_3 this l_layerManager l_item l_geographicMapCellPosition)))
            (progn
            (setf l_selectedCellPoint (jm_getPoint_0 l_geographicMapCellPosition))
            (setf l_positionedLayer (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex))
            (jm_setPosition_3 l_positionedLayer (jm_getX_0 l_selectedCellPoint) (jm_getY_0 l_selectedCellPoint) (jm_getZP_0 l_positionedLayer))
            (setf l_geographicMapCompositeInterface (slot-value l_positionedLayer 'f_allBinaryGameLayerManagerP))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (jm_update_1 (slot-value l_positionedLayer 'f_geographicMapCellPositionAreaBase) l_geographicMapInterface)))
        (setf l_cellPoint (jm_getMidPoint_0 l_geographicMapCellPosition))
        (setf l_rtsLayer (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex))
        (jm_setPosition_3 l_rtsLayer (JR.i32 (- (jm_getX_0 l_cellPoint) (jm_getHalfWidth_0 l_rtsLayer))) (JR.i32 (- (jm_getY_0 l_cellPoint) (jm_getHalfHeight_0 l_rtsLayer))) (jm_getZP_0 l_rtsLayer))
        (jm_attemptBuild_5 this l_associatedRtsLayer2 l_rtsPlayerLayerInterface l_layerManager l_rtsLayer l_itemIndex)))))

    
(unless (fboundp 'jm_attemptBuild_5) (cl-defgeneric jm_attemptBuild_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_attemptBuild_5 ((this UnitRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_layerInterface l_itemIndex)
  (let (l_cost l_capital l_stringBuffer l_advancedRTSPlayerLayerInterface l_advancedPlayerOwnedRTSLayers)
    (cl-block jreturn
        (setf l_cost (jm_getCost_0 l_layerInterface))
        (setf l_capital (jm_getCapital_0 l_rtsPlayerLayerInterface))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Trying to Build: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_layerInterface))
        (jm_append_1 l_stringBuffer " for: $")
        (jm_appendint_1 l_stringBuffer l_cost)
        (jm_append_1 l_stringBuffer " with ")
        (jm_appendint_1 l_stringBuffer (jm_getTotalMoney_0 l_capital))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "attemptBuild")
        (if (<= l_cost (jm_getTotalMoney_0 l_capital))
            (progn
            (jm_construct_1 l_layerInterface l_rtsPlayerLayerInterface)
            (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (jm_add_1 l_rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
            (jm_removeMoney_1 l_capital l_cost)
            (jm_set_2 (AssignWaypointsUtil.jm_getInstance_0) l_layerInterface l_associatedRtsLayer)
            (jm_appendAt_2 l_layerManager l_layerInterface (PlayersSingletonFactory.jstatic_total))
            (setf l_advancedRTSPlayerLayerInterface l_rtsPlayerLayerInterface)
            (setf l_advancedPlayerOwnedRTSLayers (jm_getAdvancedPlayerOwnedRTSLayers_0 l_advancedRTSPlayerLayerInterface))
            (jm_addUnit_1 l_advancedPlayerOwnedRTSLayers l_layerInterface)
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_newUnitGameNotificationEvent)))))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_noMoneyGameNotificationEvent)))))))))
(JR.inheritStatics "UnitRTSFormInput" "RTSFormInput")


(JR.classPackage "UnitRTSFormInput" "org.allbinary.game.input.form")

