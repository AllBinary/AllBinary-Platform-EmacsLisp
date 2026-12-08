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
;;;; package org.allbinary.logic.visual.transform.info.dom

(defclass TransformInfoPropertiesDocument (JObject)
  ((f_logUtil :initform nil)
   (f_document :initform nil)))

    
(defun TransformInfoPropertiesDocument.jnew_1 (l_filePath)
  (let ((this (make-instance 'TransformInfoPropertiesDocument)))
    (TransformInfoPropertiesDocument.jinit_1 this l_filePath)
    this))

(defun TransformInfoPropertiesDocument.jinit_1 (this l_filePath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_xmlFile)
    (cl-block jreturn
        (setf l_xmlFile (AbFile.jm_createAbFile_1 l_filePath))
        (setf (JR.lexicalField this 'f_document) (DomDocumentFileHelper.jm_createDocument_1 l_xmlFile))))
  this)

    
(unless (fboundp 'jm_toTransformInfoPropertiesHashMap_0) (cl-defgeneric jm_toTransformInfoPropertiesHashMap_0 (this)))
(cl-defmethod jm_toTransformInfoPropertiesHashMap_0 ((this TransformInfoPropertiesDocument))
  (let (l_transformInfoPropertiesHashMap l_transformInfosNode l_transformInfosChildNodeList l_transformInfoNodeVector l_size l_node l_transformInfoProperties l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_transformInfoPropertiesHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_transformInfosNode (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfosData.jm_getInstance_0) 'f_NAME)) 0))
            (setf l_transformInfosChildNodeList (jm_getChildNodes_0 l_transformInfosNode))
            (setf l_transformInfoNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) l_transformInfosChildNodeList))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Size: " (JR.str (jm_size_0 l_transformInfoNodeVector))) this "toTransformInfoPropertiesHashMap()")))
            (setf l_size (jm_size_0 l_transformInfoNodeVector))
            (setf l_node nil)
            (setf l_transformInfoProperties nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_node (jm_get_1 l_transformInfoNodeVector l_index))
                (setf l_transformInfoProperties (jm_getInstance_1 (TransformInfoPropertiesFactory.jm_getInstance_0) l_node))
                (jm_put_2 l_transformInfoPropertiesHashMap (jm_getName_0 l_transformInfoProperties) l_transformInfoProperties))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_transformInfoPropertiesHashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "toTransformInfoPropertiesHashMap()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformInfoPropertiesDocument" "org.allbinary.logic.visual.transform.info.dom")

