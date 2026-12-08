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
;;;; package org.allbinary.logic.control.search

(defclass SearchData (JObject)
  ())

(defvar SearchData.jcell_TOTAL_NUMBER_PAGES :jnone)
(defun SearchData.jstatic_TOTAL_NUMBER_PAGES ()
  (when (eq SearchData.jcell_TOTAL_NUMBER_PAGES :jnone) (setq SearchData.jcell_TOTAL_NUMBER_PAGES nil) (setq SearchData.jcell_TOTAL_NUMBER_PAGES "SEARCHDATA_TOTALNUMBEROFPAGES"))
  SearchData.jcell_TOTAL_NUMBER_PAGES)
(defun SearchData.jset_TOTAL_NUMBER_PAGES (value) (setq SearchData.jcell_TOTAL_NUMBER_PAGES value))
(gv-define-simple-setter SearchData.jstatic_TOTAL_NUMBER_PAGES SearchData.jset_TOTAL_NUMBER_PAGES)

(defvar SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE :jnone)
(defun SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE ()
  (when (eq SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE :jnone) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE nil) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"))
  SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE)
(defun SearchData.jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE (value) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE value))
(gv-define-simple-setter SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE SearchData.jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE)

(defvar SearchData.jcell_TOTAL_NUMBER_ITEMS :jnone)
(defun SearchData.jstatic_TOTAL_NUMBER_ITEMS ()
  (when (eq SearchData.jcell_TOTAL_NUMBER_ITEMS :jnone) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS nil) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS "SEARCHDATA_TOTALNUMBEROFITEMS"))
  SearchData.jcell_TOTAL_NUMBER_ITEMS)
(defun SearchData.jset_TOTAL_NUMBER_ITEMS (value) (setq SearchData.jcell_TOTAL_NUMBER_ITEMS value))
(gv-define-simple-setter SearchData.jstatic_TOTAL_NUMBER_ITEMS SearchData.jset_TOTAL_NUMBER_ITEMS)

(defvar SearchData.jcell_DEFAULT_PAGE_LENGTH :jnone)
(defun SearchData.jstatic_DEFAULT_PAGE_LENGTH ()
  (when (eq SearchData.jcell_DEFAULT_PAGE_LENGTH :jnone) (setq SearchData.jcell_DEFAULT_PAGE_LENGTH 0) (setq SearchData.jcell_DEFAULT_PAGE_LENGTH 10))
  SearchData.jcell_DEFAULT_PAGE_LENGTH)
(defun SearchData.jset_DEFAULT_PAGE_LENGTH (value) (setq SearchData.jcell_DEFAULT_PAGE_LENGTH value))
(gv-define-simple-setter SearchData.jstatic_DEFAULT_PAGE_LENGTH SearchData.jset_DEFAULT_PAGE_LENGTH)

(defvar SearchData.jcell_GENERATESTATICPAGES :jnone)
(defun SearchData.jstatic_GENERATESTATICPAGES ()
  (when (eq SearchData.jcell_GENERATESTATICPAGES :jnone) (setq SearchData.jcell_GENERATESTATICPAGES nil) (setq SearchData.jcell_GENERATESTATICPAGES "Generate Static Pages"))
  SearchData.jcell_GENERATESTATICPAGES)
(defun SearchData.jset_GENERATESTATICPAGES (value) (setq SearchData.jcell_GENERATESTATICPAGES value))
(gv-define-simple-setter SearchData.jstatic_GENERATESTATICPAGES SearchData.jset_GENERATESTATICPAGES)

(defvar SearchData.jcell_SEARCHBYSUMMARY :jnone)
(defun SearchData.jstatic_SEARCHBYSUMMARY ()
  (when (eq SearchData.jcell_SEARCHBYSUMMARY :jnone) (setq SearchData.jcell_SEARCHBYSUMMARY nil) (setq SearchData.jcell_SEARCHBYSUMMARY "Search By Summary"))
  SearchData.jcell_SEARCHBYSUMMARY)
(defun SearchData.jset_SEARCHBYSUMMARY (value) (setq SearchData.jcell_SEARCHBYSUMMARY value))
(gv-define-simple-setter SearchData.jstatic_SEARCHBYSUMMARY SearchData.jset_SEARCHBYSUMMARY)

(defvar SearchData.jcell_SEARCHBYDESCRIPTION :jnone)
(defun SearchData.jstatic_SEARCHBYDESCRIPTION ()
  (when (eq SearchData.jcell_SEARCHBYDESCRIPTION :jnone) (setq SearchData.jcell_SEARCHBYDESCRIPTION nil) (setq SearchData.jcell_SEARCHBYDESCRIPTION "Search By Description"))
  SearchData.jcell_SEARCHBYDESCRIPTION)
(defun SearchData.jset_SEARCHBYDESCRIPTION (value) (setq SearchData.jcell_SEARCHBYDESCRIPTION value))
(gv-define-simple-setter SearchData.jstatic_SEARCHBYDESCRIPTION SearchData.jset_SEARCHBYDESCRIPTION)

(defvar SearchData.jcell_SEARCHBYCATEGORY :jnone)
(defun SearchData.jstatic_SEARCHBYCATEGORY ()
  (when (eq SearchData.jcell_SEARCHBYCATEGORY :jnone) (setq SearchData.jcell_SEARCHBYCATEGORY nil) (setq SearchData.jcell_SEARCHBYCATEGORY "Search By Category"))
  SearchData.jcell_SEARCHBYCATEGORY)
(defun SearchData.jset_SEARCHBYCATEGORY (value) (setq SearchData.jcell_SEARCHBYCATEGORY value))
(gv-define-simple-setter SearchData.jstatic_SEARCHBYCATEGORY SearchData.jset_SEARCHBYCATEGORY)

(defvar SearchData.jcell_SEARCHCATEGORIES :jnone)
(defun SearchData.jstatic_SEARCHCATEGORIES ()
  (when (eq SearchData.jcell_SEARCHCATEGORIES :jnone) (setq SearchData.jcell_SEARCHCATEGORIES nil) (setq SearchData.jcell_SEARCHCATEGORIES "Search Categories"))
  SearchData.jcell_SEARCHCATEGORIES)
(defun SearchData.jset_SEARCHCATEGORIES (value) (setq SearchData.jcell_SEARCHCATEGORIES value))
(gv-define-simple-setter SearchData.jstatic_SEARCHCATEGORIES SearchData.jset_SEARCHCATEGORIES)

(defvar SearchData.jcell_FILENAME :jnone)
(defun SearchData.jstatic_FILENAME ()
  (when (eq SearchData.jcell_FILENAME :jnone) (setq SearchData.jcell_FILENAME nil) (setq SearchData.jcell_FILENAME "SEARCHDATA_BASEFILENAME"))
  SearchData.jcell_FILENAME)
(defun SearchData.jset_FILENAME (value) (setq SearchData.jcell_FILENAME value))
(gv-define-simple-setter SearchData.jstatic_FILENAME SearchData.jset_FILENAME)

(defvar SearchData.jcell_COLUMNNAME :jnone)
(defun SearchData.jstatic_COLUMNNAME ()
  (when (eq SearchData.jcell_COLUMNNAME :jnone) (setq SearchData.jcell_COLUMNNAME nil) (setq SearchData.jcell_COLUMNNAME "COLUMN_NAME"))
  SearchData.jcell_COLUMNNAME)
(defun SearchData.jset_COLUMNNAME (value) (setq SearchData.jcell_COLUMNNAME value))
(gv-define-simple-setter SearchData.jstatic_COLUMNNAME SearchData.jset_COLUMNNAME)

(defvar SearchData.jcell_COLUMNVALUE :jnone)
(defun SearchData.jstatic_COLUMNVALUE ()
  (when (eq SearchData.jcell_COLUMNVALUE :jnone) (setq SearchData.jcell_COLUMNVALUE nil) (setq SearchData.jcell_COLUMNVALUE "COLUMN_VALUE"))
  SearchData.jcell_COLUMNVALUE)
(defun SearchData.jset_COLUMNVALUE (value) (setq SearchData.jcell_COLUMNVALUE value))
(gv-define-simple-setter SearchData.jstatic_COLUMNVALUE SearchData.jset_COLUMNVALUE)

(defvar SearchData.jcell_PARAMS :jnone)
(defun SearchData.jstatic_PARAMS ()
  (when (eq SearchData.jcell_PARAMS :jnone) (setq SearchData.jcell_PARAMS nil) (setq SearchData.jcell_PARAMS "SEARCHDATA_PARAMS"))
  SearchData.jcell_PARAMS)
(defun SearchData.jset_PARAMS (value) (setq SearchData.jcell_PARAMS value))
(gv-define-simple-setter SearchData.jstatic_PARAMS SearchData.jset_PARAMS)

(defvar SearchData.jcell_LENGTH :jnone)
(defun SearchData.jstatic_LENGTH ()
  (when (eq SearchData.jcell_LENGTH :jnone) (setq SearchData.jcell_LENGTH nil) (setq SearchData.jcell_LENGTH "SEARCHDATA_LENGTH"))
  SearchData.jcell_LENGTH)
(defun SearchData.jset_LENGTH (value) (setq SearchData.jcell_LENGTH value))
(gv-define-simple-setter SearchData.jstatic_LENGTH SearchData.jset_LENGTH)

(defvar SearchData.jcell_ORDER :jnone)
(defun SearchData.jstatic_ORDER ()
  (when (eq SearchData.jcell_ORDER :jnone) (setq SearchData.jcell_ORDER nil) (setq SearchData.jcell_ORDER "SEARCHDATA_ORDER"))
  SearchData.jcell_ORDER)
(defun SearchData.jset_ORDER (value) (setq SearchData.jcell_ORDER value))
(gv-define-simple-setter SearchData.jstatic_ORDER SearchData.jset_ORDER)

(defvar SearchData.jcell_PAGE :jnone)
(defun SearchData.jstatic_PAGE ()
  (when (eq SearchData.jcell_PAGE :jnone) (setq SearchData.jcell_PAGE nil) (setq SearchData.jcell_PAGE "SEARCHDATA_PAGE"))
  SearchData.jcell_PAGE)
(defun SearchData.jset_PAGE (value) (setq SearchData.jcell_PAGE value))
(gv-define-simple-setter SearchData.jstatic_PAGE SearchData.jset_PAGE)

(defvar SearchData.jcell_FIELDS :jnone)
(defun SearchData.jstatic_FIELDS ()
  (when (eq SearchData.jcell_FIELDS :jnone) (setq SearchData.jcell_FIELDS nil) (setq SearchData.jcell_FIELDS "SEARCHDATA_FIELDS"))
  SearchData.jcell_FIELDS)
(defun SearchData.jset_FIELDS (value) (setq SearchData.jcell_FIELDS value))
(gv-define-simple-setter SearchData.jstatic_FIELDS SearchData.jset_FIELDS)

(defvar SearchData.jcell_FIELD :jnone)
(defun SearchData.jstatic_FIELD ()
  (when (eq SearchData.jcell_FIELD :jnone) (setq SearchData.jcell_FIELD nil) (setq SearchData.jcell_FIELD "SEARCHDATA_FIELD"))
  SearchData.jcell_FIELD)
(defun SearchData.jset_FIELD (value) (setq SearchData.jcell_FIELD value))
(gv-define-simple-setter SearchData.jstatic_FIELD SearchData.jset_FIELD)

(defvar SearchData.jcell_SORTBY :jnone)
(defun SearchData.jstatic_SORTBY ()
  (when (eq SearchData.jcell_SORTBY :jnone) (setq SearchData.jcell_SORTBY nil) (setq SearchData.jcell_SORTBY "SEARCHDATA_SORTBY"))
  SearchData.jcell_SORTBY)
(defun SearchData.jset_SORTBY (value) (setq SearchData.jcell_SORTBY value))
(gv-define-simple-setter SearchData.jstatic_SORTBY SearchData.jset_SORTBY)

(defvar SearchData.jcell_TYPE :jnone)
(defun SearchData.jstatic_TYPE ()
  (when (eq SearchData.jcell_TYPE :jnone) (setq SearchData.jcell_TYPE nil) (setq SearchData.jcell_TYPE "SEARCHDATA_TYPE"))
  SearchData.jcell_TYPE)
(defun SearchData.jset_TYPE (value) (setq SearchData.jcell_TYPE value))
(gv-define-simple-setter SearchData.jstatic_TYPE SearchData.jset_TYPE)

(defvar SearchData.jcell_PAGE_INFO :jnone)
(defun SearchData.jstatic_PAGE_INFO ()
  (when (eq SearchData.jcell_PAGE_INFO :jnone) (setq SearchData.jcell_PAGE_INFO nil) (setq SearchData.jcell_PAGE_INFO "pageInfo"))
  SearchData.jcell_PAGE_INFO)
(defun SearchData.jset_PAGE_INFO (value) (setq SearchData.jcell_PAGE_INFO value))
(gv-define-simple-setter SearchData.jstatic_PAGE_INFO SearchData.jset_PAGE_INFO)

(defvar SearchData.jcell_SEARCH :jnone)
(defun SearchData.jstatic_SEARCH ()
  (when (eq SearchData.jcell_SEARCH :jnone) (setq SearchData.jcell_SEARCH nil) (setq SearchData.jcell_SEARCH "search"))
  SearchData.jcell_SEARCH)
(defun SearchData.jset_SEARCH (value) (setq SearchData.jcell_SEARCH value))
(gv-define-simple-setter SearchData.jstatic_SEARCH SearchData.jset_SEARCH)

(defvar SearchData.jcell_MAKEPUBLIC :jnone)
(defun SearchData.jstatic_MAKEPUBLIC ()
  (when (eq SearchData.jcell_MAKEPUBLIC :jnone) (setq SearchData.jcell_MAKEPUBLIC nil) (setq SearchData.jcell_MAKEPUBLIC "Make Public"))
  SearchData.jcell_MAKEPUBLIC)
(defun SearchData.jset_MAKEPUBLIC (value) (setq SearchData.jcell_MAKEPUBLIC value))
(gv-define-simple-setter SearchData.jstatic_MAKEPUBLIC SearchData.jset_MAKEPUBLIC)

    
(defun SearchData.jnew_0 ()
  (let ((this (make-instance 'SearchData)))
    (SearchData.jinit_0 this)
    this))

(defun SearchData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "SearchData" "org.allbinary.logic.control.search")

