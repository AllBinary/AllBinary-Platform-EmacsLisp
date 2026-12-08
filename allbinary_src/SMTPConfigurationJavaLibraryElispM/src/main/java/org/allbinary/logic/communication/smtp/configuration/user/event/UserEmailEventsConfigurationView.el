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
;;;; package org.allbinary.logic.communication.smtp.configuration.user.event

(defclass UserEmailEventsConfigurationView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailEventsConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailEventsConfigurationView) (quote (DomNodeInterface )))

    
(defun UserEmailEventsConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'UserEmailEventsConfigurationView)))
    (UserEmailEventsConfigurationView.jinit_1 this l_node)
    this))

(defun UserEmailEventsConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function UserEmailEventsConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function UserEmailEventsConfigurationView.jinit_1__2) (list "?" "L:UserEmailEventsConfigurationInterface"))) this l_node))

(defun UserEmailEventsConfigurationView.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let (l_childNodeList l_emailEventConfigurationNodeVector l_size l_userEmailConfigurationNode l_userEmailEventConfigurationView l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventsConfigurationInterface) (UserEmailEventsConfiguration.jnew_0))
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf l_emailEventConfigurationNodeVector (DomSearchHelper.jm_getAllNodesNoThrow_2 (UserEmailEventConfigurationData.jstatic_NAME) l_childNodeList))
        (setf l_size (jm_size_0 l_emailEventConfigurationNodeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userEmailConfigurationNode (jm_get_1 l_emailEventConfigurationNodeVector l_index))
            (setf l_userEmailEventConfigurationView (UserEmailEventConfigurationView.jnew_1 l_userEmailConfigurationNode))
            (jm_addUserEmailEventConfiguration_1 (JR.lexicalField this 'f_userEmailEventsConfigurationInterface) (jm_getUserEmailEventConfigurationInterface_0 l_userEmailEventConfigurationView)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun UserEmailEventsConfigurationView.jinit_1__2 (this l_userEmailEventsConfigurationInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventsConfigurationInterface) l_userEmailEventsConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_getUserEmailEventsConfigurationInterface_0) (cl-defgeneric jm_getUserEmailEventsConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailEventsConfigurationInterface_0 ((this UserEmailEventsConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userEmailEventsConfigurationInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserEmailEventsConfigurationView) l_document)
  (let (l_userEmailConfigurationMapping l_node l_emailEventHashMap l_set l_eventNameArray l_size l_eventName l_userEmailEventsConfigurationInterface l_userEmailEventConfigurationView l_index)
    (cl-block jreturn
        (setf l_userEmailConfigurationMapping (UserEmailEventsConfigurationMapping.jnew_1 (JR.lexicalField this 'f_userEmailEventsConfigurationInterface)))
        (setf l_node (jm_createElement_1 l_document (UserEmailEventsConfigurationData.jstatic_NAME)))
        (setf l_emailEventHashMap (jm_getEventConfigurationHashMap_0 (jm_getUserEmailEventsConfigurationInterface_0 this)))
        (setf l_set (jm_keySet_0 l_emailEventHashMap))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Email Events Specified in file: " (JR.str (jm_size_0 l_set))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf l_eventNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_eventNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_eventName (aref l_eventNameArray l_index))
            (setf l_userEmailEventsConfigurationInterface (jm_get_1 l_emailEventHashMap l_eventName))
            (setf l_userEmailEventConfigurationView (UserEmailEventConfigurationView.jnew_1 l_userEmailEventsConfigurationInterface))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_userEmailEventConfigurationView l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "UserEmailEventsConfigurationView" "DomNodeInterface")


(JR.classPackage "UserEmailEventsConfigurationView" "org.allbinary.logic.communication.smtp.configuration.user.event")

