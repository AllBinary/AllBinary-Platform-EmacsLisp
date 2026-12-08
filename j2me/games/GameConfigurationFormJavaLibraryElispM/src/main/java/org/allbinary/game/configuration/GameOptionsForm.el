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
;;;; package org.allbinary.game.configuration

(defclass GameOptionsForm (CommandForm)
  ((f_meUtil :initform nil)))

    
(defun GameOptionsForm.jnew_4 (l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'GameOptionsForm)))
    (GameOptionsForm.jinit_4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun GameOptionsForm.jinit_4 (this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_gameFeatureFormUtil)
    (cl-block jreturn
        (progn (JR.superInit "CommandForm" 4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_meUtil) (MIDPUtil.jm_getInstance_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_addConfiguration_0 this)
        (setf l_gameFeatureFormUtil (GameFeatureFormUtil.jm_getInstance_0))
        (jm_addChoiceGroup_3 l_gameFeatureFormUtil this (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0)) (Choice.jstatic_EXCLUSIVE))
        (jm_addChoiceGroup_3 l_gameFeatureFormUtil this (jm_get_0 (GameFeatureChoiceGroups.jm_getMultipleInstance_0)) (Choice.jstatic_MULTIPLE))
        (jm_initCommands_1 this l_commandListener)
        (jm_setItemStateListener_1 this (GameFeatureItemStateListener.jnew_1 this))
        (jm_addTextFieldsIfSimulated_0 this)))
  this)

    
(unless (fboundp 'jm_closeClientInformation_1) (cl-defgeneric jm_closeClientInformation_1 (this p1)))
(cl-defmethod jm_closeClientInformation_1 ((this GameOptionsForm) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CommandForm) (function jm_close_0) this)
        (jm_save_1 this l_abeClientInformation))))

    
(unless (fboundp 'jm_addTextFieldsIfSimulated_0) (cl-defgeneric jm_addTextFieldsIfSimulated_0 (this)))
(cl-defmethod jm_addTextFieldsIfSimulated_0 ((this GameOptionsForm))
  (let (l_key l_hashtable l_listCanBeNull l_list)
    (cl-block jreturn
        (setf l_key (slot-value (OrientationData.jm_getInstance_0) 'f_ORIENTATION_SENSOR_INPUT))
        (setf l_hashtable (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0)))
        (if (not (null l_hashtable))
            (progn
            (setf l_listCanBeNull (jm_get_1 l_hashtable l_key))
            (if (not (null l_listCanBeNull))
                (progn
                (setf l_list l_listCanBeNull)
                (if (jm_contains_1 l_list (slot-value (SensorFeatureFactory.jm_getInstance_0) 'f_SIMULATED_ORIENTATION_SENSORS))
                    (progn
                    (jm_addTextFields_0 this))))))))))

    
(unless (fboundp 'jm_addTextFields_0) (cl-defgeneric jm_addTextFields_0 (this)))
(cl-defmethod jm_addTextFields_0 ((this GameOptionsForm))
  (let (l_hashtable l_size l_objectArray l_gameConfigurationTextInput l_textField l_index)
    (cl-block jreturn
        (setf l_hashtable (GameConfigurationTextInput.jm_getHashtable_0))
        (setf l_size (jm_size_0 l_hashtable))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_gameConfigurationTextInput nil)
        (setf l_textField nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameConfigurationTextInput (jm_get_1 l_hashtable (aref l_objectArray l_index)))
            (setf l_textField (TextField.jnew_4 (jm_getLabel_0 l_gameConfigurationTextInput) (jm_getText_0 l_gameConfigurationTextInput) 30 (TextField.jstatic_ANY)))
            (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this l_textField))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addConfiguration_0) (cl-defgeneric jm_addConfiguration_0 (this)))
(cl-defmethod jm_addConfiguration_0 ((this GameOptionsForm))
  (let (l_METHOD_NAME l_NAME l_list l_GAUGE_CHANGE l_stringMaker l_size l_gameConfiguration l_gauge l_index)
    (cl-block jreturn
        (setf l_METHOD_NAME "addConfiguration")
        (setf l_NAME "Name: ")
        (setf l_list (jm_getOptionsBasicArrayList_0 (GameConfigurationSingleton.jm_getInstance_0)))
        (setf l_GAUGE_CHANGE (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_GAUGE_CHANGE))
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_size (jm_size_0 l_list))
        (setf l_gameConfiguration nil)
        (setf l_gauge nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameConfiguration (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_NAME) (jm_toString_0 l_gameConfiguration))) this l_METHOD_NAME)
            (setf l_gauge (GameConfigurationGauge.jnew_1 l_gameConfiguration))
            (jm_setDefaultCommand_1 l_gauge l_GAUGE_CHANGE)
            (jm_setItemCommandListener_1 l_gauge (GameFeatureItemCommandListener.jnew_1 this))
            (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this l_gauge))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameOptionsForm) l_cmdListener)
  (let (l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_CLOSE_OPTIONS))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_DEFAULT_OPTIONS))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this GameOptionsForm) l_abeClientInformation)
  (let (l_size l_item l_index l_hashtable l_SCALE l_keyValuePersistance l_list l_size2 l_integer)
    (cl-block jreturn
        (setf l_size (jm_size_0 this))
        (setf l_item nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 this l_index))
            (if (JR.instanceOf l_item 'GameConfigurationGauge)
                (progn
                (jm_update_1 (GameConfigurationUtil.jm_getInstance_0) l_item))
                (if (JR.instanceOf l_item 'TextField)
                (progn
                (GameConfigurationTextInput.jm_update_1 l_item)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_updateCompetitionValue_0 (GameConfigurationUtil.jm_getInstance_0))
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf l_SCALE (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_SCALE))
        (jm_put_2 l_hashtable (jm_getName_0 l_SCALE) (JR.str (jm_intValue_0 (jm_getValue_0 l_SCALE))))
        (setf l_keyValuePersistance (GameConfigurationPersistanceSingleton.jm_getInstance_0))
        (jm_clear_0 l_keyValuePersistance)
        (jm_loadAll_1 l_keyValuePersistance l_abeClientInformation)
        (setf l_list (jm_getIds_0 l_keyValuePersistance))
        (jm_save_2 l_keyValuePersistance l_abeClientInformation l_hashtable)
        (setf l_size2 (jm_size_0 l_list))
        (setf l_integer nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_integer (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_delete_2 l_keyValuePersistance l_abeClientInformation (jm_intValue_0 l_integer)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "GameOptionsForm" "CommandForm")


(JR.classPackage "GameOptionsForm" "org.allbinary.game.configuration")

