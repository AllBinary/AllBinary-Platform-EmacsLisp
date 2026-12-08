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
;;;; package org.allbinary.game.layer.identification

(defclass GroupLayerManagerListener (LayerManagerEventListener)
  ((f_logUtil :initform nil)
   (f_list :initform nil)))

(defvar GroupLayerManagerListener.jcell_SINGLETON :jnone)
(defun GroupLayerManagerListener.jstatic_SINGLETON ()
  (when (eq GroupLayerManagerListener.jcell_SINGLETON :jnone) (setq GroupLayerManagerListener.jcell_SINGLETON nil) (setq GroupLayerManagerListener.jcell_SINGLETON (GroupLayerManagerListener.jnew_0)))
  GroupLayerManagerListener.jcell_SINGLETON)
(defun GroupLayerManagerListener.jset_SINGLETON (value) (setq GroupLayerManagerListener.jcell_SINGLETON value))
(gv-define-simple-setter GroupLayerManagerListener.jstatic_SINGLETON GroupLayerManagerListener.jset_SINGLETON)

    
(defun GroupLayerManagerListener.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GroupLayerManagerListener.jstatic_SINGLETON)))))

    
(defun GroupLayerManagerListener.jnew_0 ()
  (let ((this (make-instance 'GroupLayerManagerListener)))
    (GroupLayerManagerListener.jinit_0 this)
    this))

(defun GroupLayerManagerListener.jinit_0 (this)
  (JR.superInit "LayerManagerEventListener" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (jm_addListener_1 (LayerManagerEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this GroupLayerManagerListener))
  (let (l_groupList l_size l_index)
    (cl-block jreturn
        (setf l_groupList nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (jm_clear_0 l_groupList))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_getGroupSizeFromInterface_1) (cl-defgeneric jm_getGroupSizeFromInterface_1 (this p1)))
(cl-defmethod jm_getGroupSizeFromInterface_1 ((this GroupLayerManagerListener) l_groupInterfaceCompositeInterface)
  (let (l_groupInterfaceArray)
    (cl-block jreturn
        (setf l_groupInterfaceArray (jm_getGroupInterface_0 l_groupInterfaceCompositeInterface))
        (cl-return-from jreturn (jm_getGroupSize_1 this (aref l_groupInterfaceArray 0))))))

    
(unless (fboundp 'jm_getGroupSize_1) (cl-defgeneric jm_getGroupSize_1 (this p1)))
(cl-defmethod jm_getGroupSize_1 ((this GroupLayerManagerListener) l_groupInterface)
  (let (l_id)
    (cl-block jreturn
        (setf l_id (JR.i32 (jm_getGroupId_0 l_groupInterface)))
        (cl-return-from jreturn (jm_getGroupSizeById_1 this l_id)))))

    
(unless (fboundp 'jm_getList_1) (cl-defgeneric jm_getList_1 (this p1)))
(cl-defmethod jm_getList_1 ((this GroupLayerManagerListener) l_groupInterface)
  (let (l_id)
    (cl-block jreturn
        (setf l_id (JR.i32 (jm_getGroupId_0 l_groupInterface)))
        (cl-return-from jreturn (jm_getListById_1 this l_id)))))

    
(unless (fboundp 'jm_getListById_1) (cl-defgeneric jm_getListById_1 (this p1)))
(cl-defmethod jm_getListById_1 ((this GroupLayerManagerListener) l_groupId)
  (let (l_groupList)
    (cl-block jreturn
        (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_groupId))
        (cl-return-from jreturn l_groupList))))

    
(unless (fboundp 'jm_getGroupSizeById_1) (cl-defgeneric jm_getGroupSizeById_1 (this p1)))
(cl-defmethod jm_getGroupSizeById_1 ((this GroupLayerManagerListener) l_groupId)
  (let (l_groupList l_size)
    (cl-block jreturn
        (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_groupId))
        (setf l_size (jm_size_0 l_groupList))
        (cl-return-from jreturn l_size))))

    
(unless (fboundp 'jm_areAllOtherGroupsEmpty_1) (cl-defgeneric jm_areAllOtherGroupsEmpty_1 (this p1)))
(cl-defmethod jm_areAllOtherGroupsEmpty_1 ((this GroupLayerManagerListener) l_groupInterface)
  (let (l_id l_size l_groupSize l_index)
    (cl-block jreturn
        (setf l_id (JR.i32 (jm_getGroupId_0 l_groupInterface)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (/= l_id l_index)
                (progn
                (setf l_groupSize (jm_getGroupSizeById_1 this l_index))
                (if (/= l_groupSize 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Group Size: ") l_groupSize)) this "areAllOtherGroupsEmpty")
                    (cl-return-from jreturn nil))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isIdInList_2) (cl-defgeneric jm_isIdInList_2 (this p1 p2)))
(cl-defmethod jm_isIdInList_2 ((this GroupLayerManagerListener) l_id l_excludeGroupList)
  (let (l_size l_groupInterfaceArray l_groupInterface l_groupId l_size2 l_index2 l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_excludeGroupList))
        (setf l_groupInterfaceArray nil)
        (setf l_groupInterface nil)
        (setf l_groupId 0)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_groupInterfaceArray (aref (slot-value l_excludeGroupList 'f_objectArray) l_index))
            (setf l_size2 (length l_groupInterfaceArray))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf l_groupInterface (aref l_groupInterfaceArray l_index2))
                (setf l_groupId (JR.i32 (jm_getGroupId_0 l_groupInterface)))
                (if (= l_groupId l_id)
                    (progn
                    (cl-return-from jreturn t))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_areAllOtherGroupsLessThan_2) (cl-defgeneric jm_areAllOtherGroupsLessThan_2 (this p1 p2)))
(cl-defmethod jm_areAllOtherGroupsLessThan_2 ((this GroupLayerManagerListener) l_excludeGroupList l_maxSize)
  (let (l_size l_groupSize l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (not (jm_isIdInList_2 this l_index l_excludeGroupList))
                (progn
                (setf l_groupSize (jm_getGroupSizeById_1 this l_index))
                (if (>= l_groupSize l_maxSize)
                    (progn
                    (cl-return-from jreturn nil))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this GroupLayerManagerListener) l_total)
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (<= (jm_size_0 (JR.lexicalField this 'f_list)) (JR.i32 (+ l_total 1)))
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GroupLayerManagerListener) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onCreateLayerManagerEvent_1) (cl-defgeneric jm_onCreateLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onCreateLayerManagerEvent_1 ((this GroupLayerManagerListener) l_layerManagerEvent)
  (if (or (and l_layerManagerEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'LayerManagerEvent) (not (JR.instanceOf l_layerManagerEvent 'LayerManagerEvent)))) (cl-call-next-method)
  (let (l_layerInterface l_groupInterfaceArray l_size l_id l_groupList l_index)
    (cl-block jreturn
        (setf l_layerInterface (jm_getLayerInterface_0 l_layerManagerEvent))
        (setf l_groupInterfaceArray (jm_getGroupInterface_0 l_layerInterface))
        (setf l_size (length l_groupInterfaceArray))
        (setf l_id 0)
        (setf l_groupList nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_id (JR.i32 (jm_getGroupId_0 (aref l_groupInterfaceArray l_index))))
            (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_id))
            (if (null l_groupList)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "id: ") l_id)) this "onCreateLayerManagerEvent")))
            (if (not (jm_contains_1 l_groupList l_layerInterface))
                (progn
                (jm_add_1 l_groupList l_layerInterface))
                (progn
                nil)))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_onDeleteLayerManagerEvent_1) (cl-defgeneric jm_onDeleteLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onDeleteLayerManagerEvent_1 ((this GroupLayerManagerListener) l_layerManagerEvent)
  (if (or (and l_layerManagerEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'LayerManagerEvent) (not (JR.instanceOf l_layerManagerEvent 'LayerManagerEvent)))) (cl-call-next-method)
  (let (l_layerInterface l_groupInterfaceArray l_size l_id l_groupList l_index)
    (cl-block jreturn
        (setf l_layerInterface (jm_getLayerInterface_0 l_layerManagerEvent))
        (setf l_groupInterfaceArray (jm_getGroupInterface_0 l_layerInterface))
        (setf l_size (length l_groupInterfaceArray))
        (setf l_id 0)
        (setf l_groupList nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_id (JR.i32 (jm_getGroupId_0 (aref l_groupInterfaceArray l_index))))
            (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_id))
            (jm_remove_1 l_groupList l_layerInterface))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this GroupLayerManagerListener))
  (let (l_stringBuffer l_GROUP l_SPACE l_TOTAL_LABEL l_size l_groupList l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_GROUP "Group: ")
        (setf l_SPACE (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (setf l_TOTAL_LABEL (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_groupList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (jm_append_1 l_stringBuffer l_GROUP)
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer l_SPACE)
            (jm_append_1 l_stringBuffer l_TOTAL_LABEL)
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_groupList))
            (jm_append_1 l_stringBuffer l_SPACE))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "log"))))
(JR.inheritStatics "GroupLayerManagerListener" "LayerManagerEventListener")


(JR.classPackage "GroupLayerManagerListener" "org.allbinary.game.layer.identification")

