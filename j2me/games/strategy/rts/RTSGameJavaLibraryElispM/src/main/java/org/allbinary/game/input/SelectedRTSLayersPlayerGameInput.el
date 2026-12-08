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

(defclass SelectedRTSLayersPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_list :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_selectedRTSLayersList :initform nil)
   (f_preSelectedRTSLayersList :initform nil)
   (f_paintSelectedRTSLayersList :initform nil)
   (f_rtsPlayerLayerInterface :initform nil)
   (f_selectRTSLayerVisitorInterface :initform nil)
   (f_upgradeGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_downgradeGameNotificationEvent :initform nil)))

    
(defun SelectedRTSLayersPlayerGameInput.jnew_5 (l_towerInfoPaintable l_rtsPlayerLayerInterface l_list l_playerInputId l_selectRTSLayerVisitorFactoryInterface)
  (let ((this (make-instance 'SelectedRTSLayersPlayerGameInput)))
    (SelectedRTSLayersPlayerGameInput.jinit_5 this l_towerInfoPaintable l_rtsPlayerLayerInterface l_list l_playerInputId l_selectRTSLayerVisitorFactoryInterface)
    this))

(defun SelectedRTSLayersPlayerGameInput.jinit_5 (this l_towerInfoPaintable l_rtsPlayerLayerInterface l_list l_playerInputId l_selectRTSLayerVisitorFactoryInterface)
  (let (l_smallIntegerSingletonFactory l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this l_list (BasicArrayListD.jnew_0) l_playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    (setf (slot-value this 'f_selectedRTSLayersList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_preSelectedRTSLayersList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    
    
    
    
     nil)
        (jm_initInputProcessors_0 this)
        (setf (JR.lexicalField this 'f_rtsPlayerLayerInterface) l_rtsPlayerLayerInterface)
        (setf (JR.lexicalField this 'f_list) l_list)
        (setf (JR.lexicalField this 'f_selectRTSLayerVisitorInterface) (jm_create_1 l_selectRTSLayerVisitorFactoryInterface this))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_upgradeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_UPGRADE) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_downgradeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DOWNGRADE) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this SelectedRTSLayersPlayerGameInput) l_allBinaryGameLayerManager)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_upgradeGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_downgradeGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface)))))

    
(unless (fboundp 'jm_isSelected_1) (cl-defgeneric jm_isSelected_1 (this p1)))
(cl-defmethod jm_isSelected_1 ((this SelectedRTSLayersPlayerGameInput) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_rtsLayer)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this SelectedRTSLayersPlayerGameInput))
  (let (l_anyChanged l_rtsLayer l_capital l_upgradeCost l_index l_rtsPlayerGameInput)
    (cl-block jreturn
        (setf l_anyChanged nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_index))
            (if (jm_isUpgradeable_0 l_rtsLayer)
                (progn
                (setf l_capital (jm_getCapital_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
                (setf l_upgradeCost (jm_getUpgradeCost_0 l_rtsLayer))
                (if (<= l_upgradeCost (jm_getTotalMoney_0 l_capital))
                    (progn
                    (setf l_anyChanged t)
                    (jm_add_1 (JR.lexicalField this 'f_rtsPlayerLayerInterface) (UpgradeSound.jm_getInstance_0))
                    (jm_upgrade_0 l_rtsLayer)
                    (jm_removeMoney_1 l_capital l_upgradeCost)
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_upgradeGameNotificationEvent)))))
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_rtsPlayerLayerInterface) (ErrorSound.jm_getInstance_0))
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_noMoneyGameNotificationEvent)))))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (if l_anyChanged
            (progn
            (setf l_rtsPlayerGameInput (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
            (jm_updatePaintable_0 l_rtsPlayerGameInput))))))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this SelectedRTSLayersPlayerGameInput))
  (let (l_anyChanged l_rtsLayer l_downgradeCost l_capital l_index l_rtsPlayerGameInput)
    (cl-block jreturn
        (setf l_anyChanged nil)
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_index))
            (if (jm_isDowngradeable_0 l_rtsLayer)
                (progn
                (setf l_anyChanged t)
                (jm_add_1 (JR.lexicalField this 'f_rtsPlayerLayerInterface) (DowngradeSound.jm_getInstance_0))
                (setf l_downgradeCost (jm_getDowngradeCost_0 l_rtsLayer))
                (jm_downgrade_0 l_rtsLayer)
                (setf l_capital (jm_getCapital_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
                (jm_addMoney_1 l_capital l_downgradeCost)
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_downgradeGameNotificationEvent))))))))))
        (if l_anyChanged
            (progn
            (setf l_rtsPlayerGameInput (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_rtsPlayerLayerInterface)))
            (jm_updatePaintable_0 l_rtsPlayerGameInput))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM1)) (SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processInputKey_1) (cl-defgeneric jm_processInputKey_1 (this p1)))
(cl-defmethod jm_processInputKey_1 ((this SelectedRTSLayersPlayerGameInput) l_key)
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_selectedRTSLayersList)))
            (progn
            (jm_processEvent_2 (aref (JR.lexicalField this 'f_inputProcessorArray) l_key) (AllBinaryGameLayerManager.jm_getNullInstance_0) (GameKeyEvent.jstatic_NONE)))))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this SelectedRTSLayersPlayerGameInput) l_layerManager)
  (let (l_size l_key l_gameKeyEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
            (setf l_key 0)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameKeyEvent (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (setf l_key (jm_getKey_0 l_gameKeyEvent))
                (jm_processInputKey_1 this l_key))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (JR.lexicalField this 'f_isSingleKeyProcessing)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_INPUT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getSelectedBasicArrayList_0) (cl-defgeneric jm_getSelectedBasicArrayList_0 (this)))
(cl-defmethod jm_getSelectedBasicArrayList_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_addSelectedRTSLayer_1) (cl-defgeneric jm_addSelectedRTSLayer_1 (this p1)))
(cl-defmethod jm_addSelectedRTSLayer_1 ((this SelectedRTSLayersPlayerGameInput) l_selectedLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (if (eq l_selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (jm_deselectAll_0 this)
            (jm_clear_0 (JR.lexicalField this 'f_selectedRTSLayersList)))
            (progn
            (if (not (jm_contains_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_selectedLayer))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_selectedLayer)))))
        (setf (JR.lexicalField this 'f_paintSelectedRTSLayersList) (JR.lexicalField this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_1) (cl-defgeneric jm_setSelectedRTSLayer_1 (this p1)))
(cl-defmethod jm_setSelectedRTSLayer_1 ((this SelectedRTSLayersPlayerGameInput) l_selectedLayer)
  (let (l_stringBuffer l_tempList)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Selected Layer: ")
        (if (not (null l_selectedLayer))
            (progn
            (jm_append_1 l_stringBuffer (jm_getName_0 l_selectedLayer))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setSelectedRTSLayer")
        (setf (JR.lexicalField this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (jm_visit_1 (JR.lexicalField this 'f_selectRTSLayerVisitorInterface) l_selectedLayer)
        (jm_deselectAll_0 this)
        (if (> (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)) 0)
            (progn
            (jm_clear_0 (jm_getPreSelectedRTSLayersList_0 this))
            (setf l_tempList (jm_getPreSelectedRTSLayersList_0 this))
            (setf (JR.lexicalField this 'f_preSelectedRTSLayersList) (JR.lexicalField this 'f_selectedRTSLayersList))
            (setf (JR.lexicalField this 'f_selectedRTSLayersList) l_tempList)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Preselected: ") (jm_toString_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)))) this "setSelectedRTSLayer")))
        (if (not (eq l_selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_selectedLayer)))
        (setf (JR.lexicalField this 'f_paintSelectedRTSLayersList) (JR.lexicalField this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_getLastSelectedRtsLayer_0) (cl-defgeneric jm_getLastSelectedRtsLayer_0 (this)))
(cl-defmethod jm_getLastSelectedRtsLayer_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (if (jm_isAnyRTSLayerSelected_0 this)
            (progn
            (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_selectedRTSLayersList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)) 1)))))
            (progn
            (cl-return-from jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))

    
(unless (fboundp 'jm_selectAllPreselected_0) (cl-defgeneric jm_selectAllPreselected_0 (this)))
(cl-defmethod jm_selectAllPreselected_0 ((this SelectedRTSLayersPlayerGameInput))
  (let (l_stringBuffer l_rtsLayer l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Select all Preselected: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selectAllPreselected")
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 (JR.lexicalField this 'f_preSelectedRTSLayersList) l_index))
            (jm_select_0 l_rtsLayer))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_deselectAllPreselected_0) (cl-defgeneric jm_deselectAllPreselected_0 (this)))
(cl-defmethod jm_deselectAllPreselected_0 ((this SelectedRTSLayersPlayerGameInput))
  (let (l_stringBuffer l_rtsLayer l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Deselect all Preselected: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "deselectAllPreselected")
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 (JR.lexicalField this 'f_preSelectedRTSLayersList) l_index))
            (jm_deselect_0 l_rtsLayer))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_clear_0 (JR.lexicalField this 'f_preSelectedRTSLayersList)))))

    
(unless (fboundp 'jm_deselectAll_0) (cl-defgeneric jm_deselectAll_0 (this)))
(cl-defmethod jm_deselectAll_0 ((this SelectedRTSLayersPlayerGameInput))
  (let (l_rtsLayer l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 (JR.lexicalField this 'f_selectedRTSLayersList) l_index))
            (jm_deselect_0 l_rtsLayer))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_isAnyRTSLayerSelected_0) (cl-defgeneric jm_isAnyRTSLayerSelected_0 (this)))
(cl-defmethod jm_isAnyRTSLayerSelected_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_selectedRTSLayersList)) 0)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getPaintSelectedRTSLayersList_0) (cl-defgeneric jm_getPaintSelectedRTSLayersList_0 (this)))
(cl-defmethod jm_getPaintSelectedRTSLayersList_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paintSelectedRTSLayersList)))))

    
(unless (fboundp 'jm_getPreSelectedRTSLayersList_0) (cl-defgeneric jm_getPreSelectedRTSLayersList_0 (this)))
(cl-defmethod jm_getPreSelectedRTSLayersList_0 ((this SelectedRTSLayersPlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_preSelectedRTSLayersList)))))
(JR.inheritStatics "SelectedRTSLayersPlayerGameInput" "PlayerGameInput")


(JR.classPackage "SelectedRTSLayersPlayerGameInput" "org.allbinary.game.input")

