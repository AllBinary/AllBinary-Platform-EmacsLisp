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
;;;; package org.allbinary.game.configuration.feature

(defclass GameFeatureUtil (JObject)
  ((f_logUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_enumerationUtil :initform nil)
   (f_ON_GAME_FEATURE_CHANGE :initform nil)
   (f_GAME_FEATURE_CHANGED :initform nil)))

(defvar GameFeatureUtil.jcell_instance :jnone)
(defun GameFeatureUtil.jstatic_instance ()
  (when (eq GameFeatureUtil.jcell_instance :jnone) (setq GameFeatureUtil.jcell_instance nil) (setq GameFeatureUtil.jcell_instance (GameFeatureUtil.jnew_0)))
  GameFeatureUtil.jcell_instance)
(defun GameFeatureUtil.jset_instance (value) (setq GameFeatureUtil.jcell_instance value))
(gv-define-simple-setter GameFeatureUtil.jstatic_instance GameFeatureUtil.jset_instance)

(defun GameFeatureUtil.jnew_0 ()
  (let ((this (make-instance 'GameFeatureUtil)))
    (GameFeatureUtil.jinit_0 this)
    this))

(defun GameFeatureUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_ON_GAME_FEATURE_CHANGE) "onGameFeatureChange")
    (setf (slot-value this 'f_GAME_FEATURE_CHANGED) "Game Feature Changed: ")
  this)

    
(defun GameFeatureUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameFeatureUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this GameFeatureUtil) l_choiceGroup)
  (let (l_stringBuffer l_METHOD_NAME l_SELECTED_ARRAY_RETURN l_SELECTED_SEP l_selectedArray_return l_total l_features l_isSelected l_selectedChoiceLabel l_gameFeature l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_METHOD_NAME "setDefault")
        (setf l_SELECTED_ARRAY_RETURN "selectedArray_return[")
        (setf l_SELECTED_SEP "] = ")
        (setf l_selectedArray_return (JR.tagArray "Z" (JR.newArray nil (jm_size_0 l_choiceGroup))))
        (setf l_total (jm_getSelectedFlags_1 l_choiceGroup l_selectedArray_return))
        (jm_append_1 l_stringBuffer "Multiple Total Choices: ")
        (jm_appendint_1 l_stringBuffer l_total)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
        (setf l_features (Features.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_selectedArray_return))
                (cl-block jcontinue
            (setf l_isSelected (aref l_selectedArray_return l_index))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_SELECTED_ARRAY_RETURN)
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer l_SELECTED_SEP)
            (jm_appendboolean_1 l_stringBuffer l_isSelected)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
            (setf l_selectedChoiceLabel (jm_getString_1 l_choiceGroup l_index))
            (setf l_gameFeature (Feature.jm_getInstance_1 l_selectedChoiceLabel))
            (if (jm_isDefault_1 l_features l_gameFeature)
                (progn
                (jm_add_1 l_features l_gameFeature)
                (jm_setSelectedIndex_2 l_choiceGroup l_index t))
                (progn
                (jm_remove_1 l_features l_gameFeature)
                (jm_setSelectedIndex_2 l_choiceGroup l_index nil))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_updateMultiple_1) (cl-defgeneric jm_updateMultiple_1 (this p1)))
(cl-defmethod jm_updateMultiple_1 ((this GameFeatureUtil) l_choiceGroup)
  (let (l_stringBuffer l_METHOD_NAME l_SELECTED_ARRAY_RETURN l_SELECTED_SEP l_selectedArray_return l_total l_features l_isSelected l_selectedChoiceLabel l_gameFeature l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_METHOD_NAME "updateMultiple")
        (setf l_SELECTED_ARRAY_RETURN "selectedArray_return[")
        (setf l_SELECTED_SEP "] = ")
        (setf l_selectedArray_return (JR.tagArray "Z" (JR.newArray nil (jm_size_0 l_choiceGroup))))
        (setf l_total (jm_getSelectedFlags_1 l_choiceGroup l_selectedArray_return))
        (jm_append_1 l_stringBuffer "Multiple Total Choices: ")
        (jm_appendint_1 l_stringBuffer l_total)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
        (setf l_features (Features.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_selectedArray_return))
                (cl-block jcontinue
            (setf l_isSelected (aref l_selectedArray_return l_index))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_SELECTED_ARRAY_RETURN)
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer l_SELECTED_SEP)
            (jm_appendboolean_1 l_stringBuffer l_isSelected)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
            (setf l_selectedChoiceLabel (jm_getString_1 l_choiceGroup l_index))
            (setf l_gameFeature (Feature.jm_getInstance_1 l_selectedChoiceLabel))
            (if (and (not l_isSelected) (jm_isFeature_1 l_features l_gameFeature))
                (progn
                (jm_remove_1 l_features l_gameFeature))
                (if (and l_isSelected (not (jm_isFeature_1 l_features l_gameFeature)))
                (progn
                (jm_add_1 l_features l_gameFeature)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_updateExclusiveForChoiceGroup_1) (cl-defgeneric jm_updateExclusiveForChoiceGroup_1 (this p1)))
(cl-defmethod jm_updateExclusiveForChoiceGroup_1 ((this GameFeatureUtil) l_choiceGroup)
  (let (l_stringBuffer l_METHOD_NAME l_SELECTED_ARRAY_RETURN l_SELECTED_SEP l_selectedArray_return l_total l_isSelected l_selectedChoiceLabel l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_METHOD_NAME "updateExclusive")
        (setf l_SELECTED_ARRAY_RETURN "selectedArray_return[")
        (setf l_SELECTED_SEP "] = ")
        (setf l_selectedArray_return (JR.tagArray "Z" (JR.newArray nil (jm_size_0 l_choiceGroup))))
        (setf l_total (jm_getSelectedFlags_1 l_choiceGroup l_selectedArray_return))
        (jm_append_1 l_stringBuffer "Exclusive Total Choices: 1==")
        (jm_appendint_1 l_stringBuffer l_total)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_selectedArray_return))
                (cl-block jcontinue
            (setf l_isSelected (aref l_selectedArray_return l_index))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_SELECTED_ARRAY_RETURN)
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer l_SELECTED_SEP)
            (jm_appendboolean_1 l_stringBuffer l_isSelected)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
            (if l_isSelected
                (progn
                (setf l_selectedChoiceLabel (jm_getString_1 l_choiceGroup l_index))
                (jm_updateExclusive_1 this l_selectedChoiceLabel))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_isExclusive_1) (cl-defgeneric jm_isExclusive_1 (this p1)))
(cl-defmethod jm_isExclusive_1 ((this GameFeatureUtil) l_itemLabel)
  (let (l_enumeration l_name)
    (cl-block jreturn
        (setf l_enumeration (jm_keys_0 (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0))))
        (setf l_name nil)
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf l_name (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
            (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_itemLabel l_name) 0)
                (progn
                (cl-return-from jreturn t))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_updateExclusive_1) (cl-defgeneric jm_updateExclusive_1 (this p1)))
(cl-defmethod jm_updateExclusive_1 ((this GameFeatureUtil) l_selectedChoiceLabel)
  (let (l_gameFeature l_hashtable l_objectArray l_basicArrayList l_anyType l_size l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_ITEM_LABEL)) l_selectedChoiceLabel)) this "updateExclusive")
        (setf l_gameFeature (Feature.jm_getInstance_1 l_selectedChoiceLabel))
        (setf l_hashtable (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0)))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_basicArrayList nil)
        (setf l_anyType nil)
        (setf l_size (length l_objectArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref l_objectArray l_index))
            (setf l_basicArrayList (jm_get_1 l_hashtable l_anyType))
            (jm_updateExclusiveList_2 this l_gameFeature l_basicArrayList))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_updateExclusiveList_2) (cl-defgeneric jm_updateExclusiveList_2 (this p1 p2)))
(cl-defmethod jm_updateExclusiveList_2 ((this GameFeatureUtil) l_gameFeature l_list)
  (let (l_features l_addIndex l_size l_index)
    (cl-block jreturn
        (if (jm_contains_1 l_list l_gameFeature)
            (progn
            (setf l_features (Features.jm_getInstance_0))
            (setf l_addIndex (jm_indexOf_1 l_list l_gameFeature))
            (setf l_size (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (if (/= l_addIndex l_index)
                    (progn
                    (jm_remove_1 l_features (aref (slot-value l_list 'f_objectArray) l_index)))
                    (progn
                    (jm_add_1 l_features (aref (slot-value l_list 'f_objectArray) l_index)))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))


(JR.classPackage "GameFeatureUtil" "org.allbinary.game.configuration.feature")

