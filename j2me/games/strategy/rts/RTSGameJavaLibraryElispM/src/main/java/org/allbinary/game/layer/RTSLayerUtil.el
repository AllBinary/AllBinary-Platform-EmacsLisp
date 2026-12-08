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
;;;; package org.allbinary.game.layer

(defclass RTSLayerUtil (JObject)
  ((f_logUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_MAX_RELOAD_TIME :initform 0)))

(defvar RTSLayerUtil.jcell_instance :jnone)
(defun RTSLayerUtil.jstatic_instance ()
  (when (eq RTSLayerUtil.jcell_instance :jnone) (setq RTSLayerUtil.jcell_instance nil) (setq RTSLayerUtil.jcell_instance (RTSLayerUtil.jnew_0)))
  RTSLayerUtil.jcell_instance)
(defun RTSLayerUtil.jset_instance (value) (setq RTSLayerUtil.jcell_instance value))
(gv-define-simple-setter RTSLayerUtil.jstatic_instance RTSLayerUtil.jset_instance)

(defun RTSLayerUtil.jnew_0 ()
  (let ((this (make-instance 'RTSLayerUtil)))
    (RTSLayerUtil.jinit_0 this)
    this))

(defun RTSLayerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_MAX_RELOAD_TIME) (JR.ldiv (JR.i64 (Integer.jstatic_MAX_VALUE)) 100000))
  this)

    
(defun RTSLayerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createWeaponProperties_3) (cl-defgeneric jm_createWeaponProperties_3 (this p1 p2 p3)))
(cl-defmethod jm_createWeaponProperties_3 ((this RTSLayerUtil) l_weaponProperties l_currentLevel l_lastLevel)
  (let (l_reloadTime l_newWeaponProperties)
    (cl-block jreturn
        (setf l_reloadTime (jm_getReloadTime_0 l_weaponProperties))
        (if (> l_lastLevel l_currentLevel)
            (progn
            (setf l_reloadTime (JR.i64 (+ l_reloadTime 50))))
            (if (< l_lastLevel l_currentLevel)
            (progn
            (setf l_reloadTime (JR.i64 (- l_reloadTime 50))))))
        (setf l_newWeaponProperties (WeaponProperties.jnew_5 l_reloadTime (jm_getTargetingTime_0 l_weaponProperties) (jm_getUnscaled_0 (jm_getSpeed_0 l_weaponProperties)) (JR.i32 (* (JR.idiv (jm_getDamage_0 l_weaponProperties) l_lastLevel) l_currentLevel)) (jm_getDissipation_0 l_weaponProperties)))
        (cl-return-from jreturn l_newWeaponProperties))))

    
(unless (fboundp 'jm_downgrade_1) (cl-defgeneric jm_downgrade_1 (this p1)))
(cl-defmethod jm_downgrade_1 ((this RTSLayerUtil) l_rtsLayer)
  (let (l_partInterfaceArray l_size l_partInterface l_index)
    (cl-block jreturn
        (jm_setLevel_1 l_rtsLayer (JR.i32 (- (jm_getLevel_0 l_rtsLayer) 1)))
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_rtsLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_partInterface nil)
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_partInterface (aref l_partInterfaceArray l_index))
            (jm_setWeaponProperties_1 l_partInterface (jm_createWeaponProperties_3 this (jm_getWeaponProperties_0 l_partInterface) (jm_getLevel_0 l_rtsLayer) (JR.i32 (+ (jm_getLevel_0 l_rtsLayer) 1))))))))
        (jm_select_0 l_rtsLayer))))

    
(unless (fboundp 'jm_upgrade_1) (cl-defgeneric jm_upgrade_1 (this p1)))
(cl-defmethod jm_upgrade_1 ((this RTSLayerUtil) l_rtsLayer)
  (let (l_partInterfaceArray l_size l_partInterface l_index)
    (cl-block jreturn
        (jm_setLevel_1 l_rtsLayer (JR.i32 (+ (jm_getLevel_0 l_rtsLayer) 1)))
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_rtsLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_partInterface nil)
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_partInterface (aref l_partInterfaceArray l_index))
            (jm_setWeaponProperties_1 l_partInterface (jm_createWeaponProperties_3 this (jm_getWeaponProperties_0 l_partInterface) (jm_getLevel_0 l_rtsLayer) (JR.i32 (- (jm_getLevel_0 l_rtsLayer) 1))))))))
        (jm_select_0 l_rtsLayer))))

    
(unless (fboundp 'jm_getCostExponential_1) (cl-defgeneric jm_getCostExponential_1 (this p1)))
(cl-defmethod jm_getCostExponential_1 ((this RTSLayerUtil) l_cost)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (JR.i64 (* (JR.i64 (* l_cost l_cost)) l_cost)) (JR.i64 (* l_cost 1000)))))))

    
(unless (fboundp 'jm_getWeaponPropertiesCost_1) (cl-defgeneric jm_getWeaponPropertiesCost_1 (this p1)))
(cl-defmethod jm_getWeaponPropertiesCost_1 ((this RTSLayerUtil) l_weaponProperties)
  (let (l_cost)
    (cl-block jreturn
        (setf l_cost (JR.i64 (+ (JR.i64 (JR.i32 (+ (jm_getDamage_0 l_weaponProperties) (jm_getRange_0 l_weaponProperties)))) (ash (JR.ldiv (JR.lexicalField this 'f_MAX_RELOAD_TIME) (jm_getReloadTime_0 l_weaponProperties)) (- (logand 1 63))))))
        (setf l_cost (jm_getCostExponential_1 this l_cost))
        (cl-return-from jreturn (JR.i32 l_cost)))))

    
(unless (fboundp 'jm_getCost_1) (cl-defgeneric jm_getCost_1 (this p1)))
(cl-defmethod jm_getCost_1 ((this RTSLayerUtil) l_rtsLayer)
  (let (l_total l_partInterfaceArray l_size l_partInterface l_weaponProperties l_index)
    (cl-block jreturn
        (setf l_total 0)
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_rtsLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_partInterface nil)
        (setf l_weaponProperties nil)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_partInterface (aref l_partInterfaceArray l_index))
            (setf l_weaponProperties (jm_getWeaponProperties_0 l_partInterface))
            (setf l_total (JR.i32 (+ l_total (jm_getWeaponPropertiesCost_1 this l_weaponProperties)))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn l_total))))

    
(unless (fboundp 'jm_getDowngradeCost_1) (cl-defgeneric jm_getDowngradeCost_1 (this p1)))
(cl-defmethod jm_getDowngradeCost_1 ((this RTSLayerUtil) l_rtsLayer)
  (let (l_partInterfaceArray l_size l_downgradeCost l_partInterface l_weaponProperties l_downgradeWeaponCost l_currentWeaponCost l_index)
    (cl-block jreturn
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_rtsLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_downgradeCost 0)
        (setf l_partInterface nil)
        (setf l_weaponProperties nil)
        (setf l_downgradeWeaponCost 0)
        (setf l_currentWeaponCost 0)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_partInterface (aref l_partInterfaceArray l_index))
            (setf l_weaponProperties (jm_getWeaponProperties_0 l_partInterface))
            (setf l_downgradeWeaponCost (jm_getWeaponPropertiesCost_1 this (jm_createWeaponProperties_3 this l_weaponProperties (JR.i32 (- (jm_getLevel_0 l_rtsLayer) 1)) (jm_getLevel_0 l_rtsLayer))))
            (setf l_currentWeaponCost (jm_getWeaponPropertiesCost_1 this l_weaponProperties))
            (setf l_downgradeCost (JR.i32 (+ l_downgradeCost (JR.i32 (- l_currentWeaponCost l_downgradeWeaponCost))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf l_downgradeCost (JR.idiv (JR.i32 (* l_downgradeCost 9)) 10))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Total Cost: ") l_downgradeCost)) this "getDowngradeCost")
        (cl-return-from jreturn l_downgradeCost))))

    
(unless (fboundp 'jm_getUpgradeCost_1) (cl-defgeneric jm_getUpgradeCost_1 (this p1)))
(cl-defmethod jm_getUpgradeCost_1 ((this RTSLayerUtil) l_rtsLayer)
  (let (l_upgradeCost l_partInterfaceArray l_size l_partInterface l_weaponProperties l_upgradedWeaponCost l_currentWeaponCost l_index)
    (cl-block jreturn
        (setf l_upgradeCost 0)
        (setf l_partInterfaceArray (jm_getPartInterfaceArray_0 l_rtsLayer))
        (setf l_size (length l_partInterfaceArray))
        (setf l_partInterface nil)
        (setf l_weaponProperties nil)
        (setf l_upgradedWeaponCost 0)
        (setf l_currentWeaponCost 0)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_partInterface (aref l_partInterfaceArray l_index))
            (setf l_weaponProperties (jm_getWeaponProperties_0 l_partInterface))
            (setf l_upgradedWeaponCost (jm_getWeaponPropertiesCost_1 this (jm_createWeaponProperties_3 this l_weaponProperties (JR.i32 (+ (jm_getLevel_0 l_rtsLayer) 1)) (jm_getLevel_0 l_rtsLayer))))
            (setf l_currentWeaponCost (jm_getWeaponPropertiesCost_1 this l_weaponProperties))
            (setf l_upgradeCost (JR.i32 (+ l_upgradeCost (JR.i32 (- l_upgradedWeaponCost l_currentWeaponCost))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Total Cost: ") l_upgradeCost)) this "getUpgradeCost")
        (cl-return-from jreturn l_upgradeCost))))

    
(unless (fboundp 'jm_destroyAndClear_1) (cl-defgeneric jm_destroyAndClear_1 (this p1)))
(cl-defmethod jm_destroyAndClear_1 ((this RTSLayerUtil) l_list)
  (let (l_rtsLayer l_index)
    (cl-block jreturn
        (setf l_rtsLayer nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 l_list l_index))
            (jm_setDestroyed_1 l_rtsLayer t))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_clear_0 l_list))))

    
(unless (fboundp 'jm_createFakeRTSLayerHashtable_1) (cl-defgeneric jm_createFakeRTSLayerHashtable_1 (this p1)))
(cl-defmethod jm_createFakeRTSLayerHashtable_1 ((this RTSLayerUtil) l_baseRaceTrackGeographicMap)
  (let (l_hashtable l_layerManager)
    (cl-block jreturn
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf l_layerManager (FakeLayerManager.jnew_1 (GameInfo.jstatic_NONE)))
        (jm_setGeographicMapInterface_1 l_layerManager (vector l_baseRaceTrackGeographicMap))
        (jm_put_2 l_hashtable (AllBinaryGameLayerManager.jstatic_ID) l_layerManager)
        (jm_put_2 l_hashtable (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_groupCommonFactory) 'f_ID) (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))
        (cl-return-from jreturn l_hashtable))))


(JR.classPackage "RTSLayerUtil" "org.allbinary.game.layer")

