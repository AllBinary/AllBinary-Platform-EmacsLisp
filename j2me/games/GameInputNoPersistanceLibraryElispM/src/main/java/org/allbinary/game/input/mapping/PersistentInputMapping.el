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
;;;; package org.allbinary.game.input.mapping

;GameInputNoPersistanceLibrary
(defclass PersistentInputMapping (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_enumerationUtil :initform nil)
   (f_inputMapping :initform nil)
   (f_inputMappingEventListenerInterface :initform nil)
   (f_inputPersistance :initform nil)
   (f_inputMappingEvent :initform nil)))

(defvar PersistentInputMapping.jcell_instance :jnone)
(defun PersistentInputMapping.jstatic_instance ()
  (when (eq PersistentInputMapping.jcell_instance :jnone) (setq PersistentInputMapping.jcell_instance nil) (setq PersistentInputMapping.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  PersistentInputMapping.jcell_instance)
(defun PersistentInputMapping.jset_instance (value) (setq PersistentInputMapping.jcell_instance value))
(gv-define-simple-setter PersistentInputMapping.jstatic_instance PersistentInputMapping.jset_instance)

    
(defun PersistentInputMapping.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (PersistentInputMapping.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (PersistentInputMapping.jstatic_instance) (PersistentInputMapping.jnew_1 (slot-value (GamePersistanceStrings.jm_getInstance_0) 'f_SAVED_INPUT_CONFIGURATION_RECORD_ID)))))
        (cl-return-from jreturn (PersistentInputMapping.jstatic_instance)))))

    
(defun PersistentInputMapping.jnew_1 (l_name)
  (let ((this (make-instance 'PersistentInputMapping)))
    (PersistentInputMapping.jinit_1 this l_name)
    this))

(defun PersistentInputMapping.jinit_1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_inputMapping) (InputToGameKeyMapping.jnew_0))
    (setf (slot-value this 'f_inputMappingEventListenerInterface) (NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER))
    
    (setf (slot-value this 'f_inputMappingEvent) (InputMappingEvent.jnew_1 this))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputPersistance) (InputPersistance.jnew_1 l_name))))
  this)

    
(unless (fboundp 'jm_getTotalMapped_0) (cl-defgeneric jm_getTotalMapped_0 (this)))
(cl-defmethod jm_getTotalMapped_0 ((this PersistentInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (jm_getHashtable_0 (jm_getInputMapping_0 this)))))))

    
(unless (fboundp 'jm_isDefaultNew_0) (cl-defgeneric jm_isDefaultNew_0 (this)))
(cl-defmethod jm_isDefaultNew_0 ((this PersistentInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this PersistentInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputToGameKeyMapping.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this PersistentInputMapping) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_removeAll_0 (jm_getInputMapping_0 this))
        (jm_addMapping_1 (jm_getInputMapping_0 this) (jm_getDefault_0 this))
        (jm_save_1 this l_abeClientInformation))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this PersistentInputMapping) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_deleteAll_1 (JR.lexicalField this 'f_inputPersistance) l_abeClientInformation)
        (jm_save_1 this l_abeClientInformation))))

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this PersistentInputMapping) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_save_2 (JR.lexicalField this 'f_inputPersistance) l_abeClientInformation (jm_getHashtable_0 (jm_getInputMapping_0 this)))
        (jm_setInputToGameKeyMapping_1 (JR.lexicalField this 'f_inputMappingEvent) (jm_getInputMapping_0 this))
        (if (not (null (jm_getInputMappingEventListenerInterface_0 this)))
            (progn
            (jm_onInputMappingEvent_1 (jm_getInputMappingEventListenerInterface_0 this) (JR.lexicalField this 'f_inputMappingEvent)))))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this PersistentInputMapping) l_abeClientInformation)
  (let (l_list l_totalMappedTo l_size l_hashtable l_enumeration l_mappedToInput l_gameActionInput l_index l_stringBuffer)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (condition-case jcaught (progn
            (jm_loadAll_1 (JR.lexicalField this 'f_inputPersistance) l_abeClientInformation)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e)
            (jm_deleteRecoreStore_1 (JR.lexicalField this 'f_inputPersistance) l_abeClientInformation)
            (jm_setDefault_1 this l_abeClientInformation)
            (jm_loadAll_1 (JR.lexicalField this 'f_inputPersistance) l_abeClientInformation))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf l_list (jm_getList_0 (JR.lexicalField this 'f_inputPersistance)))
        (setf l_totalMappedTo 0)
        (setf l_size (jm_size_0 l_list))
        (setf l_hashtable nil)
        (setf l_enumeration nil)
        (setf l_mappedToInput nil)
        (setf l_gameActionInput nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_hashtable (aref (slot-value l_list 'f_objectArray) l_index))
            (setf l_enumeration (jm_keys_0 l_hashtable))
            (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                    (cl-block jcontinue
                (setf l_mappedToInput (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
                (setf l_gameActionInput (jm_get_1 l_hashtable l_mappedToInput))
                (setf l_totalMappedTo (JR.i32 (+ l_totalMappedTo 1)))
                (jm_add_2 (jm_getInputMapping_0 this) l_gameActionInput l_mappedToInput)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "End - Total Loaded Keys Mapped: ")
        (jm_appendint_1 l_stringBuffer (jm_getTotalMapped_0 this))
        (jm_append_1 l_stringBuffer " to: ")
        (jm_appendint_1 l_stringBuffer l_totalMappedTo)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))

    
(unless (fboundp 'jm_setInputMappingEventListenerInterface_1) (cl-defgeneric jm_setInputMappingEventListenerInterface_1 (this p1)))
(cl-defmethod jm_setInputMappingEventListenerInterface_1 ((this PersistentInputMapping) l_inputMappingEventListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputMappingEventListenerInterface) l_inputMappingEventListenerInterface))))

    
(unless (fboundp 'jm_getInputMappingEventListenerInterface_0) (cl-defgeneric jm_getInputMappingEventListenerInterface_0 (this)))
(cl-defmethod jm_getInputMappingEventListenerInterface_0 ((this PersistentInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputMappingEventListenerInterface)))))

    
(unless (fboundp 'jm_getInputMapping_0) (cl-defgeneric jm_getInputMapping_0 (this)))
(cl-defmethod jm_getInputMapping_0 ((this PersistentInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputMapping)))))

    
(unless (fboundp 'jm_isDelete_1) (cl-defgeneric jm_isDelete_1 (this p1)))
(cl-defmethod jm_isDelete_1 ((this PersistentInputMapping) l_input)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_isSystemInput_1) (cl-defgeneric jm_isSystemInput_1 (this p1)))
(cl-defmethod jm_isSystemInput_1 ((this PersistentInputMapping) l_input)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))


(JR.classPackage "PersistentInputMapping" "org.allbinary.game.input.mapping")

