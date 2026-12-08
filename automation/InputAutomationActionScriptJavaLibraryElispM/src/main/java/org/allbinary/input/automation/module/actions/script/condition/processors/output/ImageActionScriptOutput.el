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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageActionScriptOutput (BasicProfileActionScriptOutput)
  ((f_logUtil :initform nil)
   (f_saved :initform nil)
   (f_display :initform nil)
   (f_imageTypes :initform nil)
   (f_actionScriptOutputJPanel :initform nil)))

(JR.registerInterfaces (quote ImageActionScriptOutput) (quote (ImageActionScriptOutputInterface )))

(defvar ImageActionScriptOutput.jcell_NAME :jnone)
(defun ImageActionScriptOutput.jstatic_NAME ()
  (when (eq ImageActionScriptOutput.jcell_NAME :jnone) (setq ImageActionScriptOutput.jcell_NAME nil) (setq ImageActionScriptOutput.jcell_NAME "Captures"))
  ImageActionScriptOutput.jcell_NAME)
(defun ImageActionScriptOutput.jset_NAME (value) (setq ImageActionScriptOutput.jcell_NAME value))
(gv-define-simple-setter ImageActionScriptOutput.jstatic_NAME ImageActionScriptOutput.jset_NAME)

    
(defun ImageActionScriptOutput.jnew_1 (l_node)
  (let ((this (make-instance 'ImageActionScriptOutput)))
    (ImageActionScriptOutput.jinit_1 this l_node)
    this))

(defun ImageActionScriptOutput.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_childNode l_booleanString l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptOutput" 2 this (ImageActionScriptOutput.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_saved) nil)
    (setf (slot-value this 'f_display) nil)
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (ImageActionScriptOutputData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ImageActionScriptOutputData.jstatic_SAVE)) 0)
                    (progn
                    (setf l_booleanString (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setSaved_1 this (jm_booleanValue_0 l_booleanString)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ImageActionScriptOutputData.jstatic_DISPLAY)) 0)
                    (progn
                    (setf l_booleanString (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setSaved_1 this (jm_booleanValue_0 l_booleanString)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ImageActionScriptOutputData.jstatic_TYPES)) 0)
                    (progn
                    (jm_setImageTypes_1 this (ImageTypes.jnew_1 l_childNode)))
                    (progn
                    (JR.throw (JR.newException "Exception" "Action Script Output Unknown Node")))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Action Script Output Node Null"))))
        (jm_setAllowsChildren_1 this nil)
        (setf (JR.lexicalField this 'f_actionScriptOutputJPanel) (ImageActionScriptOutputJPanel.jnew_1 this))))
  this)

    
(defun ImageActionScriptOutput.jnew_0 ()
  (let ((this (make-instance 'ImageActionScriptOutput)))
    (ImageActionScriptOutput.jinit_0 this)
    this))

(defun ImageActionScriptOutput.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptOutput" 1 this (ImageActionScriptOutput.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_saved) nil)
    (setf (slot-value this 'f_display) nil)
    
     nil)
        (jm_setImageTypes_1 this (ImageTypes.jnew_0))
        (jm_setAllowsChildren_1 this nil)
        (setf (JR.lexicalField this 'f_actionScriptOutputJPanel) (ImageActionScriptOutputJPanel.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_getActionScriptOutputJPanel_0) (cl-defgeneric jm_getActionScriptOutputJPanel_0 (this)))
(cl-defmethod jm_getActionScriptOutputJPanel_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_actionScriptOutputJPanel)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this ImageActionScriptOutput))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (ImageActionScriptOutputData.jstatic_DISPLAY) (JR.boolean (jm_isDisplay_0 this)))
        (jm_put_2 l_hashMap (ImageActionScriptOutputData.jstatic_SAVE) (JR.boolean (jm_isSaved_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ImageActionScriptOutput) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node l_newNode)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptOutput) (function jm_toXmlNode_1) this l_document))
        (setf l_newNode (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (ImageActionScriptOutputData.jstatic_NAME) (jm_toHashMap_0 this)))
        (jm_appendChild_1 l_newNode (jm_toXmlNode_1 (jm_getImageTypes_0 this) l_document))
        (jm_appendChild_1 l_node l_newNode)
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this ImageActionScriptOutput) l_frame)
  (let ()
    (cl-block jreturn
        (ImageActionScriptOutputProcessor.jm_process_2 this l_frame))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getCapturedImageActionJDialog_0 (JR.lexicalField this 'f_actionScriptOutputJPanel)) t))))

    
(unless (fboundp 'jm_isSaved_0) (cl-defgeneric jm_isSaved_0 (this)))
(cl-defmethod jm_isSaved_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_saved)))))

    
(unless (fboundp 'jm_setSaved_1) (cl-defgeneric jm_setSaved_1 (this p1)))
(cl-defmethod jm_setSaved_1 ((this ImageActionScriptOutput) l_saved)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_saved) l_saved))))

    
(unless (fboundp 'jm_isDisplay_0) (cl-defgeneric jm_isDisplay_0 (this)))
(cl-defmethod jm_isDisplay_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_display)))))

    
(unless (fboundp 'jm_setDisplay_1) (cl-defgeneric jm_setDisplay_1 (this p1)))
(cl-defmethod jm_setDisplay_1 ((this ImageActionScriptOutput) l_display)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_display) l_display))))

    
(unless (fboundp 'jm_future_toString_0) (cl-defgeneric jm_future_toString_0 (this)))
(cl-defmethod jm_future_toString_0 ((this ImageActionScriptOutput))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer " Is Save: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isSaved_0 this))
        (jm_append_1 l_stringBuffer " Is Display: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isDisplay_0 this))
        (jm_append_1 l_stringBuffer " ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getImageTypes_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_future_toString_0 this) this "log"))))

    
(unless (fboundp 'jm_getImageTypes_0) (cl-defgeneric jm_getImageTypes_0 (this)))
(cl-defmethod jm_getImageTypes_0 ((this ImageActionScriptOutput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageTypes)))))

    
(unless (fboundp 'jm_setImageTypes_1) (cl-defgeneric jm_setImageTypes_1 (this p1)))
(cl-defmethod jm_setImageTypes_1 ((this ImageActionScriptOutput) l_imageTypes)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageTypes) l_imageTypes))))
(JR.inheritStatics "ImageActionScriptOutput" "BasicProfileActionScriptOutput")
(JR.inheritStatics "ImageActionScriptOutput" "ImageActionScriptOutputInterface")


(JR.classPackage "ImageActionScriptOutput" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

