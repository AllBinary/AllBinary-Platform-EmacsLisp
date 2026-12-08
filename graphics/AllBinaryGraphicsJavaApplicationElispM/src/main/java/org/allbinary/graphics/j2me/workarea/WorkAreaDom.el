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
;;;; package org.allbinary.graphics.j2me.workarea

(defclass WorkAreaDom (JObject)
  ((f_name :initform nil)
   (f_canvasNodeList :initform nil)))

(defvar WorkAreaDom.jcell_WORKAREA :jnone)
(defun WorkAreaDom.jstatic_WORKAREA ()
  (when (eq WorkAreaDom.jcell_WORKAREA :jnone) (setq WorkAreaDom.jcell_WORKAREA nil) (setq WorkAreaDom.jcell_WORKAREA "workArea"))
  WorkAreaDom.jcell_WORKAREA)
(defun WorkAreaDom.jset_WORKAREA (value) (setq WorkAreaDom.jcell_WORKAREA value))
(gv-define-simple-setter WorkAreaDom.jstatic_WORKAREA WorkAreaDom.jset_WORKAREA)

(defvar WorkAreaDom.jcell_NAME :jnone)
(defun WorkAreaDom.jstatic_NAME ()
  (when (eq WorkAreaDom.jcell_NAME :jnone) (setq WorkAreaDom.jcell_NAME nil) (setq WorkAreaDom.jcell_NAME "name"))
  WorkAreaDom.jcell_NAME)
(defun WorkAreaDom.jset_NAME (value) (setq WorkAreaDom.jcell_NAME value))
(gv-define-simple-setter WorkAreaDom.jstatic_NAME WorkAreaDom.jset_NAME)

(defvar WorkAreaDom.jcell_FRAMES :jnone)
(defun WorkAreaDom.jstatic_FRAMES ()
  (when (eq WorkAreaDom.jcell_FRAMES :jnone) (setq WorkAreaDom.jcell_FRAMES nil) (setq WorkAreaDom.jcell_FRAMES "frames"))
  WorkAreaDom.jcell_FRAMES)
(defun WorkAreaDom.jset_FRAMES (value) (setq WorkAreaDom.jcell_FRAMES value))
(gv-define-simple-setter WorkAreaDom.jstatic_FRAMES WorkAreaDom.jset_FRAMES)

    
(defun WorkAreaDom.jnew_1 (l_document)
  (let ((this (make-instance 'WorkAreaDom)))
    (WorkAreaDom.jinit_1 this l_document)
    this))

(defun WorkAreaDom.jinit_1 (this l_document)
    
    
  (let (l_workAreaNodeList l_numberOfworkAreas l_numberOfNodes l_nameNode l_nameTextNode)
    (cl-block jreturn
        (setf l_workAreaNodeList (jm_getElementsByTagName_1 l_document (WorkAreaDom.jstatic_WORKAREA)))
        (if (not (null l_workAreaNodeList))
            (progn
            (setf l_numberOfworkAreas (jm_getLength_0 l_workAreaNodeList))
            (if (= l_numberOfworkAreas 1)
                (progn
                (setf l_numberOfNodes (jm_getLength_0 l_workAreaNodeList))
                (setf l_nameNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (WorkAreaDom.jstatic_NAME) (jm_getChildNodes_0 (jm_item_1 l_workAreaNodeList 0))))
                (setf l_nameTextNode (jm_getFirstChild_0 l_nameNode))
                (setf (JR.lexicalField this 'f_name) (jm_getNodeValue_0 l_nameTextNode)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Wrong Number of WorkAreas: " (JR.str l_numberOfworkAreas))))))
            (setf (JR.lexicalField this 'f_canvasNodeList) (jm_getChildrenWithoutTextNodes_2 (DomHelper.jm_getInstance_0) (WorkAreaDom.jstatic_FRAMES) (jm_getChildNodes_0 (jm_item_1 l_workAreaNodeList 0)))))
            (progn
            (JR.throw (JR.newException "Exception" "workArea Node Not Found"))))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this WorkAreaDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getCanvasNodes_0) (cl-defgeneric jm_getCanvasNodes_0 (this)))
(cl-defmethod jm_getCanvasNodes_0 ((this WorkAreaDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_canvasNodeList)))))


(JR.classPackage "WorkAreaDom" "org.allbinary.graphics.j2me.workarea")

