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

(defclass GameFeatureFormUtil (JObject)
  ((f_logUtil :initform nil)
   (f_meUtil :initform nil)))

(defvar GameFeatureFormUtil.jcell_instance :jnone)
(defun GameFeatureFormUtil.jstatic_instance ()
  (when (eq GameFeatureFormUtil.jcell_instance :jnone) (setq GameFeatureFormUtil.jcell_instance nil) (setq GameFeatureFormUtil.jcell_instance (GameFeatureFormUtil.jnew_0)))
  GameFeatureFormUtil.jcell_instance)
(defun GameFeatureFormUtil.jset_instance (value) (setq GameFeatureFormUtil.jcell_instance value))
(gv-define-simple-setter GameFeatureFormUtil.jstatic_instance GameFeatureFormUtil.jset_instance)

(defun GameFeatureFormUtil.jnew_0 ()
  (let ((this (make-instance 'GameFeatureFormUtil)))
    (GameFeatureFormUtil.jinit_0 this)
    this))

(defun GameFeatureFormUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_meUtil) (MIDPUtil.jm_getInstance_0))
  this)

    
(defun GameFeatureFormUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameFeatureFormUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getChoiceGroup_3) (cl-defgeneric jm_getChoiceGroup_3 (this p1 p2 p3)))
(cl-defmethod jm_getChoiceGroup_3 ((this GameFeatureFormUtil) l_hashtable l_name l_option)
  (let (l_stringMaker l_choiceGroup l_list l_features l_ADD_CHOICE l_GET_CHOICE_GROUP l_size l_gameFeature l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_choiceGroup (ChoiceGroup.jnew_4 l_name l_option (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (NullImage.jstatic_NULL_IMAGE_ARRAY)))
        (setf l_list (jm_get_1 l_hashtable l_name))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_ADD_CHOICE ": Adding Choice: ")
        (setf l_GET_CHOICE_GROUP "getChoiceGroup")
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameFeature (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker l_name) l_ADD_CHOICE) (jm_toString_0 l_gameFeature))) this l_GET_CHOICE_GROUP)
            (jm_append_2 l_choiceGroup (jm_toString_0 l_gameFeature) (NullImage.jstatic_NULL_IMAGE))
            (if (jm_isFeature_1 l_features l_gameFeature)
                (progn
                (jm_setSelectedIndex_2 l_choiceGroup l_index t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_choiceGroup))))

    
(unless (fboundp 'jm_addChoiceGroup_3) (cl-defgeneric jm_addChoiceGroup_3 (this p1 p2 p3)))
(cl-defmethod jm_addChoiceGroup_3 ((this GameFeatureFormUtil) l_form l_hashtable l_option)
  (let (l_stringMaker l_ADDING_CHOICE_GROUP l_ADD_CHOICE_GROUP l_size l_objectArray l_name l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_ADDING_CHOICE_GROUP "Adding Choice Group: ")
        (setf l_ADD_CHOICE_GROUP "addChoiceGroup")
        (setf l_size (jm_size_0 l_hashtable))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_name nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_name (aref l_objectArray l_index))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_ADDING_CHOICE_GROUP) l_name)) this l_ADD_CHOICE_GROUP)
            (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) l_form (jm_getChoiceGroup_3 this l_hashtable l_name l_option)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this GameFeatureFormUtil) l_form)
  (let (l_size l_item l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_form))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 l_form l_index))
            (if (JR.instanceOf l_item 'GameConfigurationGauge)
                (progn
                (jm_setDefault_1 (GameConfigurationUtil.jm_getInstance_0) l_item))
                (if (JR.instanceOf l_item 'ChoiceGroup)
                (progn
                (jm_setDefault_1 (GameFeatureUtil.jm_getInstance_0) l_item)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "GameFeatureFormUtil" "org.allbinary.game.configuration.feature")

