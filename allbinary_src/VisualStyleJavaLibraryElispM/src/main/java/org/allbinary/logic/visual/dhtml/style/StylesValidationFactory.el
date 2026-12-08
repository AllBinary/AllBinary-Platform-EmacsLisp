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
;;;; package org.allbinary.logic.visual.dhtml.style

(defclass StylesValidationFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar StylesValidationFactory.jcell_instance :jnone)
(defun StylesValidationFactory.jstatic_instance ()
  (when (eq StylesValidationFactory.jcell_instance :jnone) (setq StylesValidationFactory.jcell_instance nil) (setq StylesValidationFactory.jcell_instance (StylesValidationFactory.jnew_0)))
  StylesValidationFactory.jcell_instance)
(defun StylesValidationFactory.jset_instance (value) (setq StylesValidationFactory.jcell_instance value))
(gv-define-simple-setter StylesValidationFactory.jstatic_instance StylesValidationFactory.jset_instance)

    
(defun StylesValidationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StylesValidationFactory.jstatic_instance)))))

    
(defun StylesValidationFactory.jnew_0 ()
  (let ((this (make-instance 'StylesValidationFactory)))
    (StylesValidationFactory.jinit_0 this)
    this))

(defun StylesValidationFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this StylesValidationFactory) (l_document t))
  (let (l_commonStrings l_nodeList l_stylesNode l_styleNodeList l_styleNode l_cssElementStyleNodeList l_styleNodesIndex l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_nodeList (jm_getElementsByTagName_1 l_document (slot-value (StylesData.jm_getInstance_0) 'f_NAME)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Style Present: " (XmlDocumentHelper.jm_toString_1 l_document)) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Styles Present: " (JR.str (jm_getLength_0 l_nodeList))) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_stylesNode (jm_item_1 l_nodeList l_index))
            (setf l_styleNodeList (DomSearchHelper.jm_getAllNodes_2 (slot-value (StyleData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_stylesNode)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Style Nodes Present: " (JR.str (jm_size_0 l_styleNodeList))) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
            (progn
                (setf l_styleNodesIndex 0)
                (cl-block jbreak (while (< l_styleNodesIndex (jm_size_0 l_styleNodeList))
                    (cl-block jcontinue
                (setf l_styleNode (jm_get_1 l_styleNodeList l_styleNodesIndex))
                (setf l_cssElementStyleNodeList (DomSearchHelper.jm_getAllNodes_2 (slot-value (CssElementData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_styleNode)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Element Nodes Present: " (JR.str (jm_size_0 l_cssElementStyleNodeList))) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
                (cl-return-from jreturn (CssElementsValidationFactory.jm_getInstance_1 l_cssElementStyleNodeList)))
                    (setf l_styleNodesIndex (JR.i32 (+ l_styleNodesIndex 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No Style Present" this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (cl-return-from jreturn (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'StylesValidationFactory.jm_getInstance_1) (cl-defgeneric StylesValidationFactory.jm_getInstance_1 (p1)))
(cl-defmethod StylesValidationFactory.jm_getInstance_1 ((l_hashMap t))
  (let (l_stylesDocument)
    (cl-block jreturn
        (setf l_stylesDocument (jm_get_1 l_hashMap (NameSpaceRequestParamData.jstatic_DOCUMENT)))
        (cl-return-from jreturn (jm_getInstance_1 (StylesValidationFactory.jm_getInstance_0) l_stylesDocument)))))


(JR.classPackage "StylesValidationFactory" "org.allbinary.logic.visual.dhtml.style")

