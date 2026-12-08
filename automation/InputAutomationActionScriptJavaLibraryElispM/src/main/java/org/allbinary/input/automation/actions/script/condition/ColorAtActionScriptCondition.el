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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass ColorAtActionScriptCondition (BasicProfileActionScriptCondition)
  ((f_logUtil :initform nil)
   (f_colorAtActionScriptConditionJPanel :initform nil)
   (f_point :initform nil)
   (f_colorRangeInterface :initform nil)))

(JR.registerInterfaces (quote ColorAtActionScriptCondition) (quote (ColorAtActionScriptConditionInterface )))

(defvar ColorAtActionScriptCondition.jcell_NAME :jnone)
(defun ColorAtActionScriptCondition.jstatic_NAME ()
  (when (eq ColorAtActionScriptCondition.jcell_NAME :jnone) (setq ColorAtActionScriptCondition.jcell_NAME nil) (setq ColorAtActionScriptCondition.jcell_NAME "If Color At"))
  ColorAtActionScriptCondition.jcell_NAME)
(defun ColorAtActionScriptCondition.jset_NAME (value) (setq ColorAtActionScriptCondition.jcell_NAME value))
(gv-define-simple-setter ColorAtActionScriptCondition.jstatic_NAME ColorAtActionScriptCondition.jset_NAME)

    
(defun ColorAtActionScriptCondition.jnew_1 (l_node)
  (let ((this (make-instance 'ColorAtActionScriptCondition)))
    (ColorAtActionScriptCondition.jinit_1 this l_node)
    this))

(defun ColorAtActionScriptCondition.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_childNode l_string l_locationY l_locationX l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 2 this (ColorAtActionScriptCondition.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_colorRangeInterface) (ColorRange.jnew_0)) nil)
        (setf (JR.lexicalField this 'f_point) (Point.jnew_2 0 0))
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (ColorAtActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_LOCATION_X)) 0)
                    (progn
                    (setf l_locationX (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (setf (slot-value (JR.lexicalField this 'f_point) 'f_x) l_locationX))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_LOCATION_Y)) 0)
                    (progn
                    (setf l_locationY (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (setf (slot-value (JR.lexicalField this 'f_point) 'f_y) l_locationY))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MIN_RED)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMinRed_1 (jm_getColorRangeInterface_0 this) l_string))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MAX_RED)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMaxRed_1 (jm_getColorRangeInterface_0 this) l_string))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MIN_GREEN)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMinGreen_1 (jm_getColorRangeInterface_0 this) l_string))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MAX_GREEN)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMaxGreen_1 (jm_getColorRangeInterface_0 this) l_string))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MIN_BLUE)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMinBlue_1 (jm_getColorRangeInterface_0 this) l_string))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ColorAtActionScriptConditionData.jstatic_MAX_BLUE)) 0)
                    (progn
                    (setf l_string (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setMaxBlue_1 (jm_getColorRangeInterface_0 this) l_string)))))))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Color At Action Script Condition Node Null"))))
        (jm_init_0 this)))
  this)

    
(defun ColorAtActionScriptCondition.jnew_0 ()
  (let ((this (make-instance 'ColorAtActionScriptCondition)))
    (ColorAtActionScriptCondition.jinit_0 this)
    this))

(defun ColorAtActionScriptCondition.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 1 this (ColorAtActionScriptCondition.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_colorRangeInterface) (ColorRange.jnew_0)) nil)
        (setf (JR.lexicalField this 'f_point) (Point.jnew_2 0 0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ColorAtActionScriptCondition))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAtActionScriptConditionJPanel) (ColorAtActionScriptConditionJPanel.jnew_1 this)))))

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this ColorAtActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this ColorAtActionScriptCondition) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this ColorAtActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getColorAtActionJDialog_0 (JR.lexicalField this 'f_colorAtActionScriptConditionJPanel)) t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this ColorAtActionScriptCondition))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_LOCATION_X) (JR.str (slot-value (jm_getPoint_0 this) 'f_x)))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_LOCATION_Y) (JR.str (slot-value (jm_getPoint_0 this) 'f_y)))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MIN_RED) (JR.str (jm_getMinRed_0 (jm_getColorRangeInterface_0 this))))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MAX_RED) (JR.str (jm_getMaxRed_0 (jm_getColorRangeInterface_0 this))))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MIN_GREEN) (JR.str (jm_getMinGreen_0 (jm_getColorRangeInterface_0 this))))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MAX_GREEN) (JR.str (jm_getMaxGreen_0 (jm_getColorRangeInterface_0 this))))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MIN_BLUE) (JR.str (jm_getMinBlue_0 (jm_getColorRangeInterface_0 this))))
        (jm_put_2 l_hashMap (ColorAtActionScriptConditionData.jstatic_MAX_BLUE) (JR.str (jm_getMaxBlue_0 (jm_getColorRangeInterface_0 this))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ColorAtActionScriptCondition) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_toXmlNode_1) this l_document))
        (jm_appendChild_1 l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (ColorAtActionScriptConditionData.jstatic_NAME) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_shouldProcess_1) (cl-defgeneric jm_shouldProcess_1 (this p1)))
(cl-defmethod jm_shouldProcess_1 ((this ColorAtActionScriptCondition) l_frame)
  (let (l_capturedBufferedImageCacheable l_bufferedImage l_automaticCacheInterface l_colorInteger l_colorCacheable l_color)
    (cl-block jreturn
        (setf l_capturedBufferedImageCacheable (jm_get_1 (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) (JR.str l_frame)))
        (setf l_bufferedImage (jm_getBufferedImage_0 l_capturedBufferedImageCacheable))
        (setf l_automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
        (setf l_colorInteger (JR.str (jm_getRGB_2 l_bufferedImage (slot-value (jm_getPoint_0 this) 'f_x) (slot-value (jm_getPoint_0 this) 'f_y))))
        (setf l_colorCacheable (jm_get_1 l_automaticCacheInterface l_colorInteger))
        (setf l_color (jm_getColor_0 l_colorCacheable))
        (if (jm_isInRange_1 (JR.lexicalField this 'f_colorRangeInterface) l_color)
            (progn
            (cl-return-from jreturn (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_shouldProcess_1) this l_frame))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this ColorAtActionScriptCondition))
  (let (l_message)
    (cl-block jreturn
        (setf l_message (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "getPoint(): ") (jm_toString_0 (jm_getPoint_0 this))) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)) (jm_toString_0 (jm_getColorRangeInterface_0 this)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_message this "log"))))

    
(unless (fboundp 'jm_getColorRangeInterface_0) (cl-defgeneric jm_getColorRangeInterface_0 (this)))
(cl-defmethod jm_getColorRangeInterface_0 ((this ColorAtActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorRangeInterface)))))

    
(unless (fboundp 'jm_setColorRangeInterface_1) (cl-defgeneric jm_setColorRangeInterface_1 (this p1)))
(cl-defmethod jm_setColorRangeInterface_1 ((this ColorAtActionScriptCondition) l_colorRangeInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorRangeInterface) l_colorRangeInterface))))
(JR.inheritStatics "ColorAtActionScriptCondition" "BasicProfileActionScriptCondition")
(JR.inheritStatics "ColorAtActionScriptCondition" "ColorAtActionScriptConditionInterface")


(JR.classPackage "ColorAtActionScriptCondition" "org.allbinary.input.automation.actions.script.condition")

